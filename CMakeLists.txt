cmake_minimum_required(VERSION 3.22)

project(NordLead2VST3 VERSION 1.0.0 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Export compile commands for tooling
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Windows 10/11 MSVC runtime & static linking friendliness
if(MSVC)
    add_compile_options(/utf-8 /MP)
    add_compile_definitions(NOMINMAX _USE_MATH_DEFINES WIN32_LEAN_AND_MEAN _CRT_SECURE_NO_WARNINGS)
endif()

# Add JUCE from external/JUCE (cloned locally or FetchContent automatically on Windows/macOS/Linux)
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/external/JUCE/CMakeLists.txt")
    add_subdirectory(external/JUCE)
else()
    include(FetchContent)
    FetchContent_Declare(
        JUCE
        GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
        GIT_TAG        8.0.4
        GIT_SHALLOW    TRUE
    )
    FetchContent_MakeAvailable(JUCE)
endif()

# ------------------------------------------------------------------------------
# Main Nord Lead 2 VST3 / Standalone Synthesizer Target
# ------------------------------------------------------------------------------
juce_add_plugin(NordLead2VST3
    COMPANY_NAME "NordCloneAudio"
    PLUGIN_MANUFACTURER_CODE Nl2A
    PLUGIN_CODE Nld2
    IS_SYNTH TRUE
    NEEDS_MIDI_INPUT TRUE
    NEEDS_MIDI_OUTPUT FALSE
    IS_MIDI_EFFECT FALSE
    EDITOR_WANTS_KEYBOARD_FOCUS TRUE
    COPY_PLUGIN_AFTER_BUILD FALSE
    FORMATS VST3 Standalone
    PRODUCT_NAME "Nord Lead 2 VA"
    VST3_CATEGORIES Instrument Synth
)

target_sources(NordLead2VST3
    PRIVATE
        Source/PluginProcessor.cpp
        Source/PluginProcessor.h
        Source/Parameters.h
        Source/NordSysEx.h
        Source/DSP/MathUtils.h
        Source/DSP/OscillatorSection.h
        Source/DSP/MultimodeFilter.h
        Source/DSP/Envelopes.h
        Source/DSP/LFO.h
        Source/DSP/NordArpeggiator.h
        Source/DSP/NordVoice.h
        Source/DSP/NordSynthEngine.h
        Source/UI/NordLookAndFeel.h
        Source/UI/SevenSegmentDisplay.h
        Source/UI/NordPanelSections.h
        Source/UI/NordPerformanceControls.h
        Source/UI/PluginEditor.cpp
        Source/UI/PluginEditor.h
)

target_include_directories(NordLead2VST3
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/Source
)

target_compile_definitions(NordLead2VST3
    PUBLIC
        JUCE_WEB_BROWSER=0
        JUCE_USE_CURL=0
        JUCE_VST3_CAN_REPLACE_VST2=0
        JUCE_DISPLAY_SPLASH_SCREEN=0
        JUCE_MODAL_LOOPS_PERMITTED=0
)

target_link_libraries(NordLead2VST3
    PRIVATE
        juce::juce_audio_utils
        juce::juce_audio_processors
        juce::juce_dsp
        juce::juce_gui_basics
        juce::juce_gui_extra
    PUBLIC
        juce::juce_recommended_config_flags
        juce::juce_recommended_warning_flags
)

# ------------------------------------------------------------------------------
# Standalone DSP & SysEx Unit Test Suite (Zero JUCE dependency, cross-platform)
# ------------------------------------------------------------------------------
add_executable(NordLead2DSPTests
    Tests/DSPTests.cpp
)

target_include_directories(NordLead2DSPTests
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/Source
)

if(MSVC)
    target_compile_options(NordLead2DSPTests PRIVATE /W4 /permissive-)
else()
    target_compile_options(NordLead2DSPTests PRIVATE -Wall -Wextra -Wpedantic)
endif()

enable_testing()
add_test(NAME NordLead2DSPTests COMMAND NordLead2DSPTests)

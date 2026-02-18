project "JoltPhysics"
    kind "StaticLib"
    language "C++"
    cppdialect "C++17"
    staticruntime "on"

    targetdir ("bin/" .. outputdir .. "/%{prj.name}")
    objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

    files
    {
        "Jolt/**.h",
        "Jolt/**.inl",
        "Jolt/**.cpp"
    }

    includedirs
    {
        "." -- so <Jolt/...> resolves
    }

    defines
    {
        "JPH_DISABLE_CUSTOM_ALLOCATOR",
        "JPH_CROSS_PLATFORM_DETERMINISTIC"
    }

    filter "system:windows"
        systemversion "latest"
        buildoptions
        {
            "/EHsc",
            "/bigobj",
            "/utf-8"
        }

    filter "configurations:Debug"
        runtime "Debug"
        symbols "on"

    filter "configurations:Release"
        runtime "Release"
        optimize "on"

    filter "configurations:Dist"
        runtime "Release"
        optimize "on"

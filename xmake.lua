---- project
set_project("slnvim")




---- task
--- main
task("task_main")
        on_run(function ()
                --- import
                import("core.base.option")
                import("core.base.task")
                import("core.base.json")

                --- default
                local _lt_default = json.loadfile("Default.json")

                --- download
                task.run("task_download", {}, _lt_default)

                --- package
                local _lt_package = option.get("package")
                --      --
                if (_lt_package == "debian") then
                        task.run("task_package_debian", {}, _lt_default)
                end
        end)

        set_menu {
                --- info
                usage = "xmake task_main",
                description = "Main Task.",

                --- option
                options = {
                        {nil, "package", "v", "debian", "Package Type."}
                }
        }
task_end()



--- download
task("task_download")
        on_run(function (_lt_default)
                import("net.http")
        end)

        set_menu {
                --- info
                usage = "xmake task_download",
                description = "Download Task.",

                --- option
                options = {
                        {nil, "download", "v", "all", "Download All."}
                }
        }
task_end()



--- package
-- debian
task("task_package_debian")
        on_run(function (_lt_default)
                os.execv(
                        "dpkg-deb",
                        {
                                "--root-owner-group",
                                "--build",
                                "install/debian"
                        }
                )
        end)
task_end()

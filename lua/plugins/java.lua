-- ~/.config/nvim/lua/plugins/java.lua
return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- ⚠️ NO tocamos vim.env.JAVA_HOME.
      -- Dejamos que jdtls arranque con tu Java 27 por defecto para no crashear.

      opts.settings = opts.settings or {}
      opts.settings.java = opts.settings.java or {}

      -- 1. Le decimos a Eclipse qué JDKs tiene disponibles en el sistema
      opts.settings.java.configuration = {
        runtimes = {
          {
            name = "JavaSE-17",
            path = "/usr/lib/jvm/java-17-openjdk",
            default = true, -- Forzamos a que el proyecto use Java 17
          },
          {
            name = "JavaSE-27",
            path = "/usr/lib/jvm/java-27-openjdk",
          }
        }
      }

      -- 2. Forzamos la estructura de Maven para evitar el error de "nesting"
      opts.settings.java.project = opts.settings.java.project or {}
      opts.settings.java.project.sourcePaths = {
        { path = "src/main/java", output = "target/classes" },
      }

      return opts
    end,
  },
}

package.path = "./src/?.lua;./src/?/init.lua;" .. package.path

require("app").run()

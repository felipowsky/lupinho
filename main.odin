package lupinho

import "core:fmt"
import "core:os"

@(private = "file")
SUCCESS_EXIT_CODE :: 0
@(private = "file")
NO_ARGUMENTS_EXIT_CODE :: 1
@(private = "file")
INVALID_COMMAND_EXIT_CODE :: 2

@(private = "file")
print_help :: proc() {
	fmt.println("TODO: implement print help")
}

@(private = "file")
build :: proc() {
	fmt.println("TODO: implement build command")
}

@(private = "file")
run :: proc() {
	fmt.println("TODO: implement run command")
}

@(private = "file")
execute :: proc(command: string) {
	if command == "help" || command == "-help" || command == "-h" || command == "--help" {
		print_help()
	} else if command == "build" {
		build()
	} else if command == "run" {
		run()
	} else {
		fmt.printfln("Command \"%s\" is invalid. Use \"lupinho help\".", command)
		os.exit(INVALID_COMMAND_EXIT_CODE)
	}
}

main :: proc() {
	if len(os.args) <= 1 {
		print_help()
		os.exit(NO_ARGUMENTS_EXIT_CODE)
	} else {
		execute(os.args[1])
	}
	os.exit(SUCCESS_EXIT_CODE)
}

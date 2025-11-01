# robot.exs
alias ToyRobot.{CommandInterpreter, CommandRunner}

# Pega o arquivo passado na linha de comando
[file | _] = System.argv()

# Lê o arquivo e transforma em lista de comandos
commands = CommandInterpreter.parse_file(file)

# Roda os comandos
CommandRunner.run(commands)

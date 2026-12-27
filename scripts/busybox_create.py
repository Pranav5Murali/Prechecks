import subprocess

command = [
    "docker",
    "run",
    "-dit",
    "--name", "busybox-container",
    "--network", "busybox",
    "c6348fa86ba0",
    "sh"
]

result = subprocess.run(command, capture_output=True, text=True)

if result.returncode == 0:
    print("Container created successfully!")
    print("Container ID:", result.stdout.strip())
else:
    print("Error creating container:")
    print(result.stderr)
    

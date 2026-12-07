#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>     // fork(), execlp()
#include <sys/types.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        // execlp(file, arg0, arg1, ..., NULL)
        execlp("ls", "ls", "-l", NULL);
        // Reached ONLY if execlp fails
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child spawned. Parent continuing execution...\n");
    }

    return 0;
}
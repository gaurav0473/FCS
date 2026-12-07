#include <stdio.h>      // printf(), perror()
#include <stdlib.h>     // exit(), EXIT_FAILURE
#include <unistd.h>     // fork(), getpid(), getppid()
#include <sys/types.h>  // pid_t

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        // Child execution path
        printf("[CHILD] PID: %d | Parent PID (PPID): %d\n", getpid(), getppid());
    } else {
        // Parent execution path
        printf("[PARENT] PID: %d | Spawned Child PID: %d\n", getpid(), pid);
    }

    return 0;
}
#version 460 core

int countLongWords(int wordLengths[4]) {
    int count = 0;
    for (int i = 0; i < 4; i++) {
        int len;
        if ((len = wordLengths[i]) > 3) {
            count += 1;
        }
    }
    return count;
}

#version 460 core

int shadowingDemo() {
    float value = 42.0;
    int parsed = int(value);
    int result = 0;
    {
        int value = parsed;
        int doubled = value * 2;
        {
            int value = doubled;
            result = value;
        }
    }
    return result; // 84
}

#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char *word;
    size_t len;
    uint64_t hash;
    uint64_t count;
} Entry;

typedef struct {
    Entry *slots;
    size_t capacity;
    size_t size;
} WordMap;

static uint64_t fnv1a(const uint8_t *data, size_t len) {
    uint64_t h = 14695981039346656037ULL;
    for (size_t i = 0; i < len; i++) {
        h ^= (uint64_t)data[i];
        h *= 1099511628211ULL;
    }
    return h;
}

static void map_init(WordMap *map, size_t initial_cap) {
    map->capacity = initial_cap;
    map->size = 0;
    map->slots = (Entry *)calloc(initial_cap, sizeof(Entry));
    if (!map->slots) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
}

static void map_grow(WordMap *map) {
    size_t new_cap = map->capacity * 2;
    Entry *new_slots = (Entry *)calloc(new_cap, sizeof(Entry));
    if (!new_slots) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    size_t mask = new_cap - 1;
    for (size_t i = 0; i < map->capacity; i++) {
        Entry e = map->slots[i];
        if (!e.word) {
            continue;
        }
        size_t idx = (size_t)e.hash & mask;
        while (new_slots[idx].word) {
            idx = (idx + 1) & mask;
        }
        new_slots[idx] = e;
    }
    free(map->slots);
    map->slots = new_slots;
    map->capacity = new_cap;
}

static void map_increment(WordMap *map, const uint8_t *word, size_t len) {
    if ((map->size + 1) * 10 >= map->capacity * 7) {
        map_grow(map);
    }
    uint64_t hash = fnv1a(word, len);
    size_t mask = map->capacity - 1;
    size_t idx = (size_t)hash & mask;

    while (map->slots[idx].word) {
        Entry *slot = &map->slots[idx];
        if (slot->hash == hash && slot->len == len && memcmp(slot->word, word, len) == 0) {
            slot->count++;
            return;
        }
        idx = (idx + 1) & mask;
    }

    char *copy = (char *)malloc(len + 1);
    if (!copy) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    memcpy(copy, word, len);
    copy[len] = '\0';

    map->slots[idx].word = copy;
    map->slots[idx].len = len;
    map->slots[idx].hash = hash;
    map->slots[idx].count = 1;
    map->size++;
}

static void map_free(WordMap *map) {
    for (size_t i = 0; i < map->capacity; i++) {
        free(map->slots[i].word);
    }
    free(map->slots);
}

static int compare_entries(const void *a, const void *b) {
    const Entry *ea = (const Entry *)a;
    const Entry *eb = (const Entry *)b;
    if (eb->count != ea->count) {
        return eb->count > ea->count ? 1 : -1;
    }
    return strcmp(ea->word, eb->word);
}

static uint8_t *read_all_bytes(const char *path, size_t *out_len) {
    FILE *fp = fopen(path, "rb");
    if (!fp) {
        fprintf(stderr, "Failed to open %s\n", path);
        exit(1);
    }
    size_t cap = 65536;
    size_t len = 0;
    uint8_t *buf = (uint8_t *)malloc(cap);
    if (!buf) {
        fclose(fp);
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    for (;;) {
        if (len == cap) {
            cap *= 2;
            uint8_t *next = (uint8_t *)realloc(buf, cap);
            if (!next) {
                free(buf);
                fclose(fp);
                fprintf(stderr, "Allocation failed\n");
                exit(1);
            }
            buf = next;
        }
        size_t n = fread(buf + len, 1, cap - len, fp);
        len += n;
        if (n == 0) {
            break;
        }
    }
    fclose(fp);
    *out_len = len;
    return buf;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: program <input_file> [top_n]\n");
        return 1;
    }
    const char *file_path = argv[1];
    size_t top_n = 10;
    if (argc > 2) {
        long parsed = strtol(argv[2], NULL, 10);
        top_n = parsed > 0 ? (size_t)parsed : 0;
    }

    size_t file_len = 0;
    uint8_t *data = read_all_bytes(file_path, &file_len);

    WordMap map;
    map_init(&map, 1024);

    size_t word_cap = 128;
    size_t word_len = 0;
    uint8_t *word_buf = (uint8_t *)malloc(word_cap);
    if (!word_buf) {
        free(data);
        map_free(&map);
        return 1;
    }

    uint64_t total = 0;
    for (size_t i = 0; i < file_len; i++) {
        uint8_t b = data[i];
        int is_upper = (b >= 'A' && b <= 'Z');
        int is_lower = (b >= 'a' && b <= 'z');
        if (is_upper || is_lower) {
            if (word_len == word_cap) {
                word_cap *= 2;
                uint8_t *next = (uint8_t *)realloc(word_buf, word_cap);
                if (!next) {
                    free(word_buf);
                    free(data);
                    map_free(&map);
                    return 1;
                }
                word_buf = next;
            }
            word_buf[word_len++] = is_upper ? (uint8_t)(b + 32) : b;
        } else if (word_len > 0) {
            map_increment(&map, word_buf, word_len);
            total++;
            word_len = 0;
        }
    }
    if (word_len > 0) {
        map_increment(&map, word_buf, word_len);
        total++;
    }

    Entry *entries = NULL;
    if (map.size > 0) {
        entries = (Entry *)malloc(map.size * sizeof(Entry));
        if (!entries) {
            free(word_buf);
            free(data);
            map_free(&map);
            return 1;
        }
        size_t pos = 0;
        for (size_t i = 0; i < map.capacity; i++) {
            if (map.slots[i].word) {
                entries[pos++] = map.slots[i];
            }
        }
        qsort(entries, map.size, sizeof(Entry), compare_entries);
    }

    size_t print_count = top_n < map.size ? top_n : map.size;
    for (size_t i = 0; i < print_count; i++) {
        printf("%s %" PRIu64 "\n", entries[i].word, entries[i].count);
    }
    printf("total %" PRIu64 " unique %zu\n", total, map.size);

    free(entries);
    free(word_buf);
    free(data);
    map_free(&map);
    return 0;
}

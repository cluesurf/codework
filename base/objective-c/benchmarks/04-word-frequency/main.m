#import <Foundation/Foundation.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char *word;
    size_t len;
    uint64_t hash;
    uint64_t count;
} WordSlot;

typedef struct {
    WordSlot *slots;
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

static void mapInit(WordMap *map, size_t initialCap) {
    map->capacity = initialCap;
    map->size = 0;
    map->slots = (WordSlot *)calloc(initialCap, sizeof(WordSlot));
    if (!map->slots) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
}

static void mapGrow(WordMap *map) {
    size_t newCap = map->capacity * 2;
    WordSlot *newSlots = (WordSlot *)calloc(newCap, sizeof(WordSlot));
    if (!newSlots) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    size_t mask = newCap - 1;
    for (size_t i = 0; i < map->capacity; i++) {
        WordSlot slot = map->slots[i];
        if (!slot.word) {
            continue;
        }
        size_t idx = (size_t)slot.hash & mask;
        while (newSlots[idx].word) {
            idx = (idx + 1) & mask;
        }
        newSlots[idx] = slot;
    }
    free(map->slots);
    map->slots = newSlots;
    map->capacity = newCap;
}

static void mapIncrement(WordMap *map, const uint8_t *word, size_t len) {
    if ((map->size + 1) * 10 >= map->capacity * 7) {
        mapGrow(map);
    }
    uint64_t hash = fnv1a(word, len);
    size_t mask = map->capacity - 1;
    size_t idx = (size_t)hash & mask;

    while (map->slots[idx].word) {
        WordSlot *slot = &map->slots[idx];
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

static void mapFree(WordMap *map) {
    for (size_t i = 0; i < map->capacity; i++) {
        free(map->slots[i].word);
    }
    free(map->slots);
}

@interface WordEntry : NSObject
@property (nonatomic, copy) NSString *word;
@property (nonatomic, assign) uint64_t count;
@end

@implementation WordEntry
@end

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (argc < 2) {
            fprintf(stderr, "Usage: program <input_file> [top_n]\n");
            return 1;
        }

        NSString *filePath = [NSString stringWithUTF8String:argv[1]];
        size_t topN = 10;
        if (argc > 2) {
            long parsed = strtol(argv[2], NULL, 10);
            topN = parsed > 0 ? (size_t)parsed : 0;
        }

        NSError *error = nil;
        NSData *data = [NSData dataWithContentsOfFile:filePath options:0 error:&error];
        if (!data) {
            fprintf(stderr, "Failed to open %s: %s\n",
                    argv[1],
                    error ? error.localizedDescription.UTF8String : "unknown error");
            return 1;
        }

        const uint8_t *bytes = (const uint8_t *)data.bytes;
        NSUInteger length = data.length;

        WordMap map;
        mapInit(&map, 1024);

        size_t wordCap = 128;
        size_t wordLen = 0;
        uint8_t *wordBuf = (uint8_t *)malloc(wordCap);
        if (!wordBuf) {
            mapFree(&map);
            return 1;
        }

        uint64_t total = 0;
        for (NSUInteger i = 0; i < length; i++) {
            uint8_t b = bytes[i];
            BOOL isUpper = (b >= 'A' && b <= 'Z');
            BOOL isLower = (b >= 'a' && b <= 'z');
            if (isUpper || isLower) {
                if (wordLen == wordCap) {
                    wordCap *= 2;
                    uint8_t *next = (uint8_t *)realloc(wordBuf, wordCap);
                    if (!next) {
                        free(wordBuf);
                        mapFree(&map);
                        return 1;
                    }
                    wordBuf = next;
                }
                wordBuf[wordLen++] = isUpper ? (uint8_t)(b + 32) : b;
            } else if (wordLen > 0) {
                mapIncrement(&map, wordBuf, wordLen);
                total++;
                wordLen = 0;
            }
        }
        if (wordLen > 0) {
            mapIncrement(&map, wordBuf, wordLen);
            total++;
        }

        NSMutableArray<WordEntry *> *entries = [NSMutableArray arrayWithCapacity:map.size];
        for (size_t i = 0; i < map.capacity; i++) {
            if (map.slots[i].word) {
                WordEntry *entry = [[WordEntry alloc] init];
                entry.word = [NSString stringWithUTF8String:map.slots[i].word];
                entry.count = map.slots[i].count;
                [entries addObject:entry];
            }
        }

        [entries sortUsingComparator:^NSComparisonResult(WordEntry *a, WordEntry *b) {
            if (b.count != a.count) {
                return b.count > a.count ? NSOrderedDescending : NSOrderedAscending;
            }
            return [a.word compare:b.word options:NSLiteralSearch];
        }];

        size_t printCount = topN < entries.count ? topN : entries.count;
        for (size_t i = 0; i < printCount; i++) {
            WordEntry *entry = entries[i];
            printf("%s %llu\n", entry.word.UTF8String, (unsigned long long)entry.count);
        }
        printf("total %llu unique %zu\n", (unsigned long long)total, map.size);

        free(wordBuf);
        mapFree(&map);
    }
    return 0;
}

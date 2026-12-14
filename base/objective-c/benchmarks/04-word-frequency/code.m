#import <Foundation/Foundation.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_ARC_ENABLED 1
#define OBJC_AUTORELEASE(x) (x)
#define OBJC_RELEASE(x) ((void)0)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_ARC_ENABLED 0
#define OBJC_AUTORELEASE(x) [(x) autorelease]
#define OBJC_RELEASE(x) [(x) release]
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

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

@interface WordEntry : NSObject {
    NSString *_word;
    uint64_t _count;
}
@property (nonatomic, copy) NSString *word;
@property (nonatomic, assign) uint64_t count;
@end

@implementation WordEntry
@synthesize word = _word;
@synthesize count = _count;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_word release];
    [super dealloc];
}
#endif
@end

@interface FrequencyResult : NSObject {
    NSArray *_entries;
    uint64_t _total;
    size_t _unique;
}
@property (nonatomic, retain) NSArray *entries;
@property (nonatomic, assign) uint64_t total;
@property (nonatomic, assign) size_t unique;
@end

@implementation FrequencyResult
@synthesize entries = _entries;
@synthesize total = _total;
@synthesize unique = _unique;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_entries release];
    [super dealloc];
}
#endif
@end

static NSInteger compareWordEntries(id lhs, id rhs, void *context) {
    (void)context;
    WordEntry *a = (WordEntry *)lhs;
    WordEntry *b = (WordEntry *)rhs;
    if (b.count != a.count) {
        return b.count > a.count ? NSOrderedDescending : NSOrderedAscending;
    }
    return [a.word compare:b.word options:NSLiteralSearch];
}

static FrequencyResult *countWordsInData(NSData *data) {
    const uint8_t *bytes = (const uint8_t *)data.bytes;
    NSUInteger length = data.length;

    WordMap map;
    mapInit(&map, 1024);

    size_t wordCap = 128;
    size_t wordLen = 0;
    uint8_t *wordBuf = (uint8_t *)malloc(wordCap);
    if (!wordBuf) {
        mapFree(&map);
        return nil;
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
                    return nil;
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

    NSMutableArray *entries = [NSMutableArray arrayWithCapacity:map.size];
    for (size_t i = 0; i < map.capacity; i++) {
        if (map.slots[i].word) {
            WordEntry *entry = [[WordEntry alloc] init];
            entry.word = [NSString stringWithUTF8String:map.slots[i].word];
            entry.count = map.slots[i].count;
            [entries addObject:entry];
            OBJC_RELEASE(entry);
        }
    }

    [entries sortUsingFunction:compareWordEntries context:NULL];

    FrequencyResult *result = [[FrequencyResult alloc] init];
    result.entries = entries;
    result.total = total;
    result.unique = map.size;

    free(wordBuf);
    mapFree(&map);
    return OBJC_AUTORELEASE(result);
}

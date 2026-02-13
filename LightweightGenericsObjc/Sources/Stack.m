#import "Stack.h"

@interface Stack ()
@property (nonatomic, strong) NSMutableArray *storage;
@end

@implementation Stack

- (instancetype)init {
    self = [super init];
    if (self) {
        _storage = [NSMutableArray array];
    }
    return self;
}

- (void)push:(id)object {
    [self.storage addObject:object];
}

- (id)pop {
    id object = self.storage.lastObject;
    [self.storage removeLastObject];
    return object;
}

- (id)peek {
    return self.storage.lastObject;
}

- (NSUInteger)count {
    return self.storage.count;
}

@end
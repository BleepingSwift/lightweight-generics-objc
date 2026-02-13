#import "User.h"

@implementation User

- (instancetype)initWithIdentifier:(NSString *)identifier
                              name:(NSString *)name
                             score:(NSUInteger)score {
    self = [super init];
    if (self) {
        _identifier = [identifier copy];
        _name = [name copy];
        _score = score;
    }
    return self;
}

@end
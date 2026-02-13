#import "DemoResult.h"

@implementation DemoResult

- (instancetype)initWithTitle:(NSString *)title
                       detail:(NSString *)detail
                      success:(BOOL)success {
    self = [super init];
    if (self) {
        _title = [title copy];
        _detail = [detail copy];
        _success = success;
    }
    return self;
}

@end
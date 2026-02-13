#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DemoResult : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic) BOOL success;

- (instancetype)initWithTitle:(NSString *)title
                       detail:(NSString *)detail
                      success:(BOOL)success;

@end

NS_ASSUME_NONNULL_END
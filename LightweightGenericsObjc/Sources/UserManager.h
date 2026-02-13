#import <Foundation/Foundation.h>

@class User;

NS_ASSUME_NONNULL_BEGIN

@interface UserManager : NSObject

@property (nonatomic, copy, readonly) NSArray<User *> *allUsers;

- (void)addUser:(User *)user;
- (nullable User *)userWithID:(NSString *)identifier;
- (NSArray<User *> *)usersMatchingPredicate:(NSPredicate *)predicate;
- (NSDictionary<NSString *, NSNumber *> *) scoresByName;

@end

NS_ASSUME_NONNULL_END
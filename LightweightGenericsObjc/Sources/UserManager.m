#import "UserManager.h"
#import "User.h"

@interface UserManager ()
@property (nonatomic, strong) NSMutableArray<User *> *users;
@end

@implementation UserManager

- (instancetype)init {
    self = [super init];
    if (self) {
        _users = [NSMutableArray array];
    }
    return self;
}

- (void)addUser:(User *)user {
    [self.users addObject:user];
}

- (NSArray<User *> *)allUsers {
    return [self.users copy];
}

- (nullable User *)userWithID:(NSString *)identifier {
    for (User *user in self.users) {
        if ([user.identifier isEqualToString:identifier]) {
            return user;
        }
    }
    return nil;
}

- (NSArray<User *> *)usersMatchingPredicate:(NSPredicate *)predicate {
    return [self.users filteredArrayUsingPredicate:predicate];
}

- (NSDictionary<NSString *, NSNumber *> *)scoresByName {
    NSMutableDictionary<NSString *, NSNumber *> *result = [NSMutableDictionary dictionary];
    for (User *user in self.users) {
        result[user.name] = @(user.score);
    }
    return [result copy];
}

@end
#import "ViewController.h"
#import "Stack.h"
#import "User.h"
#import "UserManager.h"
#import "DemoResult.h"

@interface ViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray<DemoResult *> *results;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Lightweight Generics";
    self.view.backgroundColor = [UIColor systemBackgroundColor];

    [self runDemos];
    [self setupTableView];
}

#pragma mark - UI Setup

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    self.tableView.translatesAutoresizingMaskIntoConstraints = NO;
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"Cell"];
    [self.view addSubview:self.tableView];

    [NSLayoutConstraint activateConstraints:@[
        [self.tableView.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.tableView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.tableView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.tableView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
    ]];
}

#pragma mark - Demos

- (void)runDemos {
    NSMutableArray<DemoResult *> *allResults = [NSMutableArray array];

    [allResults addObjectsFromArray:[self demoTypedCollections]];
    [allResults addObjectsFromArray:[self demoGenericStack]];
    [allResults addObjectsFromArray:[self demoCovariance]];
    [allResults addObjectsFromArray:[self demoUserManager]];
    [allResults addObjectsFromArray:[self demoScoresDictionary]];

    self.results = [allResults copy];
}

- (NSArray<DemoResult *> *)demoTypedCollections {
    // Typed NSArray - compiler knows the element type
    NSArray<NSString *> *names = @[@"Alice", @"Bob", @"Charlie"];
    NSString *first = names.firstObject;
    NSUInteger length = first.length;

    NSString *detail = [NSString stringWithFormat:@"First name: %@ (length %lu)", first, (unsigned long)length];

    // Typed NSDictionary
    NSDictionary<NSString *, NSNumber *> *scores = @{@"Alice": @95, @"Bob": @87};
    NSNumber *aliceScore = scores[@"Alice"];

    NSString *dictDetail = [NSString stringWithFormat:@"Alice's score: %@", aliceScore];

    // Typed NSSet
    NSURL *url1 = [NSURL URLWithString:@"https://apple.com"];
    NSURL *url2 = [NSURL URLWithString:@"https://developer.apple.com"];
    NSSet<NSURL *> *bookmarks = [NSSet setWithObjects:url1, url2, nil];

    NSString *setDetail = [NSString stringWithFormat:@"%lu bookmarks stored", (unsigned long)bookmarks.count];

    return @[
        [[DemoResult alloc] initWithTitle:@"Typed NSArray" detail:detail success:YES],
        [[DemoResult alloc] initWithTitle:@"Typed NSDictionary" detail:dictDetail success:YES],
        [[DemoResult alloc] initWithTitle:@"Typed NSSet" detail:setDetail success:YES],
    ];
}

- (NSArray<DemoResult *> *)demoGenericStack {
    Stack<NSString *> *stringStack = [[Stack alloc] init];
    [stringStack push:@"Hello"];
    [stringStack push:@"World"];
    [stringStack push:@"Generics"];

    NSString *peeked = [stringStack peek];
    NSString *popped = [stringStack pop];
    NSUInteger remaining = stringStack.count;

    NSString *detail = [NSString stringWithFormat:@"Peeked: %@, Popped: %@, Remaining: %lu",
                        peeked, popped, (unsigned long)remaining];

    // Demonstrate stack with numbers
    Stack<NSNumber *> *numberStack = [[Stack alloc] init];
    [numberStack push:@10];
    [numberStack push:@20];
    [numberStack push:@30];

    NSNumber *top = [numberStack pop];
    NSString *numDetail = [NSString stringWithFormat:@"Popped: %@, Remaining: %lu",
                           top, (unsigned long)numberStack.count];

    return @[
        [[DemoResult alloc] initWithTitle:@"Stack<NSString *>" detail:detail success:YES],
        [[DemoResult alloc] initWithTitle:@"Stack<NSNumber *>" detail:numDetail success:YES],
    ];
}

- (NSArray<DemoResult *> *)demoCovariance {
    // __covariant allows assigning Stack<NSString *> to Stack<NSObject *>
    Stack<NSString *> *stringStack = [[Stack alloc] init];
    [stringStack push:@"Covariant"];
    [stringStack push:@"Example"];

    Stack<NSObject *> *objectStack = stringStack; // OK because of __covariant
    NSObject *obj = [objectStack peek];

    NSString *detail = [NSString stringWithFormat:@"objectStack peek: %@ (class: %@)",
                        obj, NSStringFromClass([obj class])];

    return @[
        [[DemoResult alloc] initWithTitle:@"Covariance (__covariant)" detail:detail success:YES],
    ];
}

- (NSArray<DemoResult *> *)demoUserManager {
    UserManager *manager = [[UserManager alloc] init];

    User *alice = [[User alloc] initWithIdentifier:@"001" name:@"Alice" score:95];
    User *bob = [[User alloc] initWithIdentifier:@"002" name:@"Bob" score:87];
    User *charlie = [[User alloc] initWithIdentifier:@"003" name:@"Charlie" score:72];

    [manager addUser:alice];
    [manager addUser:bob];
    [manager addUser:charlie];

    // Typed return from userWithID:
    User *found = [manager userWithID:@"002"];
    NSString *foundDetail = [NSString stringWithFormat:@"Found user: %@ (score: %lu)",
                             found.name, (unsigned long)found.score];

    // Typed predicate result
    NSPredicate *highScorers = [NSPredicate predicateWithFormat:@"score >= 85"];
    NSArray<User *> *topUsers = [manager usersMatchingPredicate:highScorers];

    NSMutableArray<NSString *> *topNames = [NSMutableArray array];
    for (User *user in topUsers) {
        [topNames addObject:user.name];
    }

    NSString *predicateDetail = [NSString stringWithFormat:@"Score >= 85: %@",
                                 [topNames componentsJoinedByString:@", "]];

    return @[
        [[DemoResult alloc] initWithTitle:@"UserManager lookup" detail:foundDetail success:(found != nil)],
        [[DemoResult alloc] initWithTitle:@"Predicate filtering" detail:predicateDetail success:YES],
    ];
}

- (NSArray<DemoResult *> *)demoScoresDictionary {
    UserManager *manager = [[UserManager alloc] init];
    [manager addUser:[[User alloc] initWithIdentifier:@"001" name:@"Alice" score:95]];
    [manager addUser:[[User alloc] initWithIdentifier:@"002" name:@"Bob" score:87]];

    // Typed dictionary return
    NSDictionary<NSString *, NSNumber *> *scores = [manager scoresByName];

    NSMutableArray<NSString *> *entries = [NSMutableArray array];
    [scores enumerateKeysAndObjectsUsingBlock:^(NSString *name, NSNumber *score, BOOL *stop) {
        [entries addObject:[NSString stringWithFormat:@"%@: %@", name, score]];
    }];

    NSString *detail = [entries componentsJoinedByString:@", "];

    return @[
        [[DemoResult alloc] initWithTitle:@"Typed NSDictionary return" detail:detail success:YES],
    ];
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.results.count;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return @"Generic Type Demos";
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Cell" forIndexPath:indexPath];

    DemoResult *result = self.results[(NSUInteger)indexPath.row];

    UIListContentConfiguration *config = [UIListContentConfiguration subtitleCellConfiguration];
    config.text = result.title;
    config.secondaryText = result.detail;
    config.secondaryTextProperties.numberOfLines = 0;
    config.secondaryTextProperties.color = [UIColor secondaryLabelColor];

    if (result.success) {
        config.image = [UIImage systemImageNamed:@"checkmark.circle.fill"];
        config.imageProperties.tintColor = [UIColor systemGreenColor];
    } else {
        config.image = [UIImage systemImageNamed:@"xmark.circle.fill"];
        config.imageProperties.tintColor = [UIColor systemRedColor];
    }

    cell.contentConfiguration = config;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;

    return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

@end
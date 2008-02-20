#import "MYLanguageModel.h"

@implementation MYLanguageModel
@synthesize language;
@synthesize path;
@synthesize checked;
- (id)initWithDictionary:(NSDictionary *)dictionary {
    self = [super init];
    if (self) {
      _language = [dictionary objectForKey:@"language"];
      _path = [dictionary objectForKey:@"path"];
      _checked = false;
    }
    return self;
}

- (NSString *)description {
    return [NSString stringWithFormat:@"%@ (%@)", _language, _path];
}

// dealloc
- (void)dealloc {
    [_language release];
    [_path release];
    [super dealloc];
}
@end
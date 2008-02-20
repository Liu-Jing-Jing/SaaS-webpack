// NoteDatabaseManager.m
#import "NoteDatabaseManager.h"
#import "SQLiteWrapper.h"
#import "SQLiteResultSet.h"

@implementation NoteDatabaseManager

static NoteDatabaseManager *sharedManager = nil;

+ (NoteDatabaseManager *)sharedManager {
    @synchronized(self) {
        if (sharedManager == nil) {
            sharedManager = [[self alloc] init];
        }
    }
    return sharedManager;
}

- (id)init {
    if (self = [super init]) {
        dbWrapper = [[SQLiteWrapper sharedInstance] retain];
    }
    return self;
}

- (BOOL)initializeDatabase {
    if (![dbWrapper openDatabase]) {
        return NO;
    }
    
    return [dbWrapper createNotesTable];
}

- (NSInteger)addNote:(Note *)note {
    return [dbWrapper addNoteWithTitle:note.title 
                              content:note.content 
                            createdAt:note.createdAt 
                            remindAt:note.remindAt 
                           attachment:note.attachment];
}

- (BOOL)updateNote:(Note *)note {
    return [dbWrapper updateNote:note.noteId 
                          title:note.title 
                        content:note.content 
                       remindAt:note.remindAt 
                     attachment:note.attachment 
                    completedAt:note.completedAt];
}

- (BOOL)deleteNote:(NSInteger)noteId {
    return [dbWrapper deleteNote:noteId];
}

- (NSMutableArray *)getAllNotes {
    NSMutableArray *notes = [NSMutableArray array];
    SQLiteResultSet *rs = [dbWrapper getAllNotes];
    
    while ([rs next]) {
        Note *note = [[[Note alloc] initWithResultSet:rs] autorelease];
        [notes addObject:note];
    }
    
    [rs close];
    return notes;
}

- (Note *)getNoteById:(NSInteger)noteId {
    SQLiteResultSet *rs = [dbWrapper getNoteById:noteId];
    Note *note = nil;
    
    if ([rs next]) {
        note = [[[Note alloc] initWithResultSet:rs] autorelease];
    }
    
    [rs close];
    return note;
}

- (void)dealloc {
    [dbWrapper release];
    [super dealloc];
}

@end

@implementation Note

@synthesize noteId, title, content, createdAt, remindAt, attachment, completedAt, updatedAt;

- (id)init {
    if (self = [super init]) {
        self.createdAt = [NSDate date];
        self.updatedAt = [NSDate date];
    }
    return self;
}

- (id)initWithResultSet:(SQLiteResultSet *)rs {
    if (self = [super init]) {
        self.noteId = [rs intForColumn:@"id"];
        self.title = [rs stringForColumn:@"title"];
        self.content = [rs stringForColumn:@"content"];
        
        double createdAtInterval = [rs doubleForColumn:@"created_at"];
        self.createdAt = [NSDate dateWithTimeIntervalSince1970:createdAtInterval];
        
        double remindAtInterval = [rs doubleForColumn:@"remind_at"];
        if (![rs columnIsNull:@"remind_at"]) {
            self.remindAt = [NSDate dateWithTimeIntervalSince1970:remindAtInterval];
        }
        
        self.attachment = [rs dataForColumn:@"attachment"];
        
        double completedAtInterval = [rs doubleForColumn:@"completed_at"];
        if (![rs columnIsNull:@"completed_at"]) {
            self.completedAt = [NSDate dateWithTimeIntervalSince1970:completedAtInterval];
        }
        
        double updatedAtInterval = [rs doubleForColumn:@"updated_at"];
        self.updatedAt = [NSDate dateWithTimeIntervalSince1970:updatedAtInterval];
    }
    return self;
}

- (void)dealloc {
  [title release];
  [content release];
  [createdAt release];
  [remindAt release];
  [attachment release];
  [completedAt release];
  [updatedAt release];
  [super dealloc];
}

@end
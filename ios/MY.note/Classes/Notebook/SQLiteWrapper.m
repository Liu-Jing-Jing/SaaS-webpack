// SQLiteWrapper.m
#import "SQLiteWrapper.h"
#import "SQLiteResultSet.h"

@implementation SQLiteWrapper

static SQLiteWrapper *sharedInstance = nil;

+ (SQLiteWrapper *)sharedInstance {
    @synchronized(self) {
        if (sharedInstance == nil) {
            sharedInstance = [[self alloc] init];
        }
    }
    return sharedInstance;
}

- (id)init {
    if (self = [super init]) {
        db = NULL;
    }
    return self;
}

- (BOOL)openDatabase {
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = [paths objectAtIndex:0];
    NSString *dbPath = [documentsDirectory stringByAppendingPathComponent:@"notes.db"];
    
    int result = sqlite3_open([dbPath UTF8String], &db);
    
    if (result != SQLITE_OK) {
        NSLog(@"Could not open database: %s", sqlite3_errmsg(db));
        return NO;
    }
    
    return YES;
}

- (void)closeDatabase {
    if (db) {
        sqlite3_close(db);
        db = NULL;
    }
}

- (BOOL)createNotesTable {
    NSString *sql = @"CREATE TABLE IF NOT EXISTS notes ("
                    "id INTEGER PRIMARY KEY AUTOINCREMENT, "
                    "title TEXT, "
                    "content TEXT, "
                    "created_at REAL, "
                    "remind_at REAL, "
                    "attachment BLOB, "
                    "completed_at REAL, "
                    "updated_at REAL)";
    
    char *errorMsg = NULL;
    int result = sqlite3_exec(db, [sql UTF8String], NULL, NULL, &errorMsg);
    
    if (result != SQLITE_OK) {
        NSLog(@"Error creating table: %s", errorMsg);
        if (errorMsg) {
            sqlite3_free(errorMsg);
        }
        return NO;
    }
    
    return YES;
}

- (NSInteger)addNoteWithTitle:(NSString *)title 
                     content:(NSString *)content 
                   createdAt:(NSDate *)createdAt 
                   remindAt:(NSDate *)remindAt 
                  attachment:(NSData *)attachment {
    
    NSString *sql = @"INSERT INTO notes (title, content, created_at, remind_at, attachment, updated_at) "
                    "VALUES (?, ?, ?, ?, ?, ?)";
    
    sqlite3_stmt *stmt;
    int result = sqlite3_prepare_v2(db, [sql UTF8String], -1, &stmt, NULL);
    
    if (result != SQLITE_OK) {
        NSLog(@"Error preparing statement: %s", sqlite3_errmsg(db));
        return -1;
    }
    
    // Bind parameters
    sqlite3_bind_text(stmt, 1, [title UTF8String], -1, SQLITE_TRANSIENT);
    sqlite3_bind_text(stmt, 2, [content UTF8String], -1, SQLITE_TRANSIENT);
    sqlite3_bind_double(stmt, 3, [createdAt timeIntervalSince1970]);
    
    if (remindAt) {
        sqlite3_bind_double(stmt, 4, [remindAt timeIntervalSince1970]);
    } else {
        sqlite3_bind_null(stmt, 4);
    }
    
    if (attachment) {
        sqlite3_bind_blob(stmt, 5, [attachment bytes], [attachment length], SQLITE_TRANSIENT);
    } else {
        sqlite3_bind_null(stmt, 5);
    }
    
    sqlite3_bind_double(stmt, 6, [[NSDate date] timeIntervalSince1970]);
    
    result = sqlite3_step(stmt);
    
    sqlite3_finalize(stmt);
    
    if (result != SQLITE_DONE) {
        NSLog(@"Error executing statement: %s", sqlite3_errmsg(db));
        return -1;
    }
    
    return sqlite3_last_insert_rowid(db);
}

- (BOOL)updateNote:(NSInteger)noteId 
             title:(NSString *)title 
           content:(NSString *)content 
          remindAt:(NSDate *)remindAt 
        attachment:(NSData *)attachment 
       completedAt:(NSDate *)completedAt {
    
    NSString *sql = @"UPDATE notes SET title = ?, content = ?, remind_at = ?, "
                    "attachment = ?, completed_at = ?, updated_at = ? WHERE id = ?";
    
    sqlite3_stmt *stmt;
    int result = sqlite3_prepare_v2(db, [sql UTF8String], -1, &stmt, NULL);
    
    if (result != SQLITE_OK) {
        NSLog(@"Error preparing statement: %s", sqlite3_errmsg(db));
        return NO;
    }
    
    // Bind parameters
    sqlite3_bind_text(stmt, 1, [title UTF8String], -1, SQLITE_TRANSIENT);
    sqlite3_bind_text(stmt, 2, [content UTF8String], -1, SQLITE_TRANSIENT);
    
    if (remindAt) {
        sqlite3_bind_double(stmt, 3, [remindAt timeIntervalSince1970]);
    } else {
        sqlite3_bind_null(stmt, 3);
    }
    
    if (attachment) {
        sqlite3_bind_blob(stmt, 4, [attachment bytes], [attachment length], SQLITE_TRANSIENT);
    } else {
        sqlite3_bind_null(stmt, 4);
    }
    
    if (completedAt) {
        sqlite3_bind_double(stmt, 5, [completedAt timeIntervalSince1970]);
    } else {
        sqlite3_bind_null(stmt, 5);
    }
    
    sqlite3_bind_double(stmt, 6, [[NSDate date] timeIntervalSince1970]);
    sqlite3_bind_int(stmt, 7, (int)noteId);
    
    result = sqlite3_step(stmt);
    
    sqlite3_finalize(stmt);
    
    if (result != SQLITE_DONE) {
        NSLog(@"Error executing statement: %s", sqlite3_errmsg(db));
        return NO;
    }
    
    return YES;
}

- (BOOL)deleteNote:(NSInteger)noteId {
    NSString *sql = @"DELETE FROM notes WHERE id = ?";
    
    sqlite3_stmt *stmt;
    int result = sqlite3_prepare_v2(db, [sql UTF8String], -1, &stmt, NULL);
    
    if (result != SQLITE_OK) {
        NSLog(@"Error preparing statement: %s", sqlite3_errmsg(db));
        return NO;
    }
    
    sqlite3_bind_int(stmt, 1, (int)noteId);
    
    result = sqlite3_step(stmt);
    
    sqlite3_finalize(stmt);
    
    if (result != SQLITE_DONE) {
        NSLog(@"Error executing statement: %s", sqlite3_errmsg(db));
        return NO;
    }
    
    return YES;
}

- (SQLiteResultSet *)getAllNotes {
    NSString *sql = @"SELECT * FROM notes ORDER BY updated_at DESC";
    
    sqlite3_stmt *stmt;
    int result = sqlite3_prepare_v2(db, [sql UTF8String], -1, &stmt, NULL);
    
    if (result != SQLITE_OK) {
        NSLog(@"Error preparing statement: %s", sqlite3_errmsg(db));
        return nil;
    }
    
    return [[[SQLiteResultSet alloc] initWithStatement:stmt] autorelease];
}

- (SQLiteResultSet *)getNoteById:(NSInteger)noteId {
    NSString *sql = @"SELECT * FROM notes WHERE id = ?";
    
    sqlite3_stmt *stmt;
    int result = sqlite3_prepare_v2(db, [sql UTF8String], -1, &stmt, NULL);
    
    if (result != SQLITE_OK) {
        NSLog(@"Error preparing statement: %s", sqlite3_errmsg(db));
        return nil;
    }
    
    sqlite3_bind_int(stmt, 1, (int)noteId);
    
    return [[[SQLiteResultSet alloc] initWithStatement:stmt] autorelease];
}

- (void)dealloc {
    [self closeDatabase];
    [super dealloc];
}

@end

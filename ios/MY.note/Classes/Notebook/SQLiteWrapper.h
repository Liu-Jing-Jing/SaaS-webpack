// SQLiteWrapper.h
#import <Foundation/Foundation.h>
#import <sqlite3.h>

@class SQLiteResultSet;

@interface SQLiteWrapper : NSObject {
    sqlite3 *db;
}

+ (SQLiteWrapper *)sharedInstance;
- (BOOL)openDatabase;
- (void)closeDatabase;
- (BOOL)createNotesTable;
- (NSInteger)addNoteWithTitle:(NSString *)title 
                     content:(NSString *)content 
                   createdAt:(NSDate *)createdAt 
                   remindAt:(NSDate *)remindAt 
                  attachment:(NSData *)attachment;
- (BOOL)updateNote:(NSInteger)noteId 
             title:(NSString *)title 
           content:(NSString *)content 
          remindAt:(NSDate *)remindAt 
        attachment:(NSData *)attachment 
       completedAt:(NSDate *)completedAt;
- (BOOL)deleteNote:(NSInteger)noteId;
- (SQLiteResultSet *)getAllNotes;
- (SQLiteResultSet *)getNoteById:(NSInteger)noteId;

@end

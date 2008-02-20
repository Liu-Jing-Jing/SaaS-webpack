#import <UIKit/UIKit.h>
#import "MYSandboxItem.h"
#import "MYSandboxSection.h"

@class HTTPServer;

@interface MYSandboxViewController : UITableViewController {
    NSMutableArray *_documents;
    NSMutableArray *_sectionTitles;
    NSMutableArray *_sectionItems;
    NSMutableArray *_sections;
    NSString *_selectedVersion;
    NSString *_selectedDocument;
}

@property (nonatomic, retain) NSMutableArray *documents;
@property (nonatomic, retain) NSMutableArray *sectionTitles;
@property (nonatomic, retain) NSMutableArray *sectionItems;
@property (nonatomic, retain) NSMutableArray *sections;
@property (nonatomic, retain) NSString *selectedVersion;
@property (nonatomic, retain) NSString *selectedDocument;

- (void)loadDocumentStructure;
- (void)startHTTPServerWithPath:(NSString *)path;

@end
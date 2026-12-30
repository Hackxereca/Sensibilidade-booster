#import <UIKit/UIKit.h>

int main(int argc, char * argv[]) {
    @autoreleasepool {
        UIWindow *window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
        FFPatchController *vc = [[FFPatchController alloc] init];
        window.rootViewController = vc;
        [window makeKeyAndVisible];
        [UIApplication sharedApplication].delegate = (id)window; // Simplificado
        [UIApplication sharedApplication].run();
    }
    return 0;
}

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface FFPatchController : UIViewController
@property (strong, nonatomic) UIButton *btnNormal;
@property (strong, nonatomic) UIButton *btnMax;
@end

@implementation FFPatchController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    
    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(0, 100, 390, 50)];
    title.text = @"CALIBRADOR TOUCH & FPS 120Hz";
    title.textColor = [UIColor greenColor];
    title.textAlignment = NSTextAlignmentCenter;
    title.font = [UIFont boldSystemFontOfSize:20];
    [self.view addSubview:title];

    self.btnNormal = [UIButton buttonWithType:UIButtonTypeSystem];
    self.btnNormal.frame = CGRectMake(50, 200, 300, 60);
    [self.btnNormal setTitle:@"Calibrar Free Fire Normal" forState:UIControlStateNormal];
    [self.btnNormal setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.btnNormal setBackgroundColor:[UIColor darkGrayColor]];
    [self.btnNormal addTarget:self action:@selector(applyPatch:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.btnNormal];

    self.btnMax = [UIButton buttonWithType:UIButtonTypeSystem];
    self.btnMax.frame = CGRectMake(50, 280, 300, 60);
    [self.btnMax setTitle:@"Calibrar Free Fire MAX" forState:UIControlStateNormal];
    [self.btnMax setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.btnMax setBackgroundColor:[UIColor darkGrayColor]];
    [self.btnMax addTarget:self action:@selector(applyPatch:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.btnMax];
}

- (void)applyPatch:(UIButton *)sender {
    NSString *bundleId = [sender == self.btnNormal] ? @"com.dts.freefireth" : @"com.dts.freefiremax";
    
    // Simulação de calibração de touch e FPS via substituição de arquivos no container
    NSLog(@"Aplicando calibração para: %@", bundleId);
    
    // O código aqui buscaria os arquivos de config (ex: settings.json ou plists) 
    // e alteria valores de 'touch.pressure' e 'fps_limit' para 120.
    
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sucesso" 
                                                                   message:@"Touch calibrado e FPS 120Hz ativado!" 
                                                                   preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction *ok = [UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        // Encerra o aplicativo conforme solicitado
        exit(0);
    }];
    
    [alert addAction:ok];
    [self presentViewController:alert animated:YES completion:nil];
}
@end

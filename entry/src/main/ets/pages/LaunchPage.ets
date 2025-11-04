// 从basic模块导入工具类
import { RouterMap, PreferenceUtil, AppStorageMap, Logger, RouterModule } from 'basic';

@ComponentV2
struct LaunchPage {
  aboutToAppear(): void {
    setTimeout(() => {
      let privacyState = PreferenceUtil.getInstance().get(AppStorageMap.PRIVACY_POLICY_KEY, '0')
      if (privacyState === '1') {
        Logger.info('LaunchPage', '用户已同意隐私政策')
        RouterModule.replace(RouterMap.MAIN_ENTRY)
      } else {
        Logger.info('LaunchPage', '用户未同意隐私政策')
        RouterModule.replace(RouterMap.PRIVACY_POLICY_PAGE)
      }
    }, 2000);
  }

  build() {
    NavDestination() {
      Column() {
        Image($r('app.media.logo')).width(192).height(192)
        Column() {
          Text('学途').fontSize(24).fontWeight(FontWeight.Medium).fontColor($r('app.color.primary_blue'))
          Text('开启学习之旅').fontSize(16).fontWeight(FontWeight.Medium).fontColor($r('app.color.text_primary'))
        }.margin({ top: 220 })
      }.margin({ top: 177 })
    }
    .hideTitleBar(true)
    .backgroundColor($r('app.color.bg_primary'))
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}

@Builder
export function LaunchPageBuilder() {
  LaunchPage();
}
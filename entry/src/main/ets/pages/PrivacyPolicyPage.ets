// 从basic模块导入工具类
import { RouterMap, PreferenceUtil, AppStorageMap } from 'basic';
import { RouterModule } from 'basic/src/main/ets/utils/RouterModule';
import { common } from '@kit.AbilityKit';

@Component
struct PrivacyPolicyPage {
  build() {
    NavDestination() {
      Scroll() {
        Column() {
          Text('欢迎使用学习课堂应用！\n\n' +
            '我们非常重视您的隐私保护和个人信息安全。本隐私政策旨在向您说明我们如何收集、使用、存储和保护您的个人信息，' +
            '以及您享有的相关权利。请您在使用我们的服务前，仔细阅读并充分理解本隐私政策的全部内容。\n\n' +
            '1. 信息收集\n' +
            '我们会根据您使用的服务，收集必要的个人信息，以提供更好的服务体验。\n\n' +
            '2. 信息使用\n' +
            '我们收集的信息仅用于提供、维护和改进我们的服务。\n\n' +
            '3. 信息保护\n' +
            '我们采取严格的安全措施，保护您的个人信息不被未经授权的访问、使用或泄露。\n\n' +
            '4. 您的权利\n' +
            '您有权访问、更正或删除您的个人信息。\n\n' +
            '继续使用我们的服务，即表示您同意我们按照本隐私政策的规定收集、使用和保护您的个人信息。')
            .fontSize(16)
            .padding(20)

          Row({ space: 12 }) {
            Button('取消')
              .layoutWeight(1)
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.text_primary'))
              .backgroundColor($r('app.color.bg_primary'))
              .onClick(() => {
                let context: common.UIAbilityContext = getContext(this) as common.UIAbilityContext;
                context.terminateSelf()
              })
            Button('同意')
              .layoutWeight(1)
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.text_primary'))
              .backgroundColor($r('app.color.bg_primary'))
              .onClick(() => {
                PreferenceUtil.getInstance().put(AppStorageMap.PRIVACY_POLICY_KEY, '1')
                RouterModule.replace(RouterMap.MAIN_ENTRY)
              })
          }
          .margin({ bottom: 16 })
        }
        .height('100%').padding({ left: 16, right: 16 }).justifyContent(FlexAlign.SpaceBetween)
      }.scrollBar(BarState.Off).edgeEffect(EdgeEffect.Spring)
    }.hideTitleBar(true).expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}

@Builder
export function PrivacyPolicyPageBuilder() {
  PrivacyPolicyPage();
}
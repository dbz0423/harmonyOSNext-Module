@Component
export struct MainPage {
  @State message: string = 'ProfilePage';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.message = 'Welcome';
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}

@Builder
export function ProfilePageBuilder() {
  MainPage()
}

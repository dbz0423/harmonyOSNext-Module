@Observed
export class CourseInfo {
  @Track id: number = 0
  @Track title: string = ''
  @Track instructor: string = ''
  @Track thumbnail: ResourceStr = ''
  @Track rating: number = 0
}

export interface CourseDetailParams {
  courseId: number;
  courseTitle: string;
}
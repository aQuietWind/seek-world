package seek.world.entity.entity.fiction;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ChapterEntity {
    private Long chapterId;
    private Long fictionId;
    private String chapterTitle;
    private String chapterText;
    private Long wordCount;
    private Integer checkState;
    private OffsetDateTime createTime;
    private Boolean deleted;
}

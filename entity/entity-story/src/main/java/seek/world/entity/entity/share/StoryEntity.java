package seek.world.entity.entity.share;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class StoryEntity {
    private Long storyId;
    private Long userId;
    private Long seriesId;
    private String storyTitle;
    private String storyText;
    private String imageUrlJson;
    private String topic;
    private Integer checkState;
    private OffsetDateTime createTime;
    private Boolean deleted;
}

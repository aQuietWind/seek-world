package seek.world.entity.entity.writing;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class WritingEntity {
    private Long writingId;
    private Long questionId;
    private Long userId;
    private String questionTitle;
    private String writingTextPrior;
    private String writingText;
    private String imageUrlJson;
    private Integer imageCount;
    private String topic;
    private Integer checkState;
    private String createTime;
    private Boolean deleted;
}

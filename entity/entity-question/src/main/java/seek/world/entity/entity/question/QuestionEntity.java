package seek.world.entity.entity.question;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;


@AllArgsConstructor
@NoArgsConstructor
@Data
public class QuestionEntity {
    private String writingId;
    private String questionId;
    private String userId;
    private String questionTitle;
    private String writingTextPrior;
    private String writingText;
    private String imageUrlJson;
    private Integer imageCount;
    private String topic;
    private Integer checkState;
    private OffsetDateTime createTime;
    private Boolean deleted;
}

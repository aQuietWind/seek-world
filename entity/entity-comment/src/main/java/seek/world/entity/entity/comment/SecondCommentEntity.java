package seek.world.entity.entity.comment;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class SecondCommentEntity {
    private Long secondCommentId;
    private Long firstCommentId;
    private Long userId;
    private String commentText;
    private String imageUrl;
    private Integer likeCount;
    private OffsetDateTime createTime;
    private Boolean deleted;
}

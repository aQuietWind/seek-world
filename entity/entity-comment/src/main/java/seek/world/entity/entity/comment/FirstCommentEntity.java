package seek.world.entity.entity.comment;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class FirstCommentEntity {
    private Long firstCommentId;
    private Long targetId;
    private Long userId;
    private String commentText;
    private String imageUrl;
    private Integer type;
    private Integer secondCommentCount;
    private OffsetDateTime createTime;
    private Boolean deleted;
}

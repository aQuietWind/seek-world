package seek.world.entity.entity.suggestion;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ReplyEntity {
    private Long replyId;
    private Long suggestionId;
    private Long repliedUserId;
    private Long replyAdminId;
    private String replyText;
    private OffsetDateTime createTime;
}

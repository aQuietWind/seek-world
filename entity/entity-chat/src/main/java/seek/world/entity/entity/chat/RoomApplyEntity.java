package seek.world.entity.entity.chat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class RoomApplyEntity {
    private Long applyId;
    private Long applyUserId;
    private Long replyUserId;
    private OffsetDateTime createTime;
    private Boolean replied;
    private Boolean agreed;
}

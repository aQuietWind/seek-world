package seek.world.entity.entity.chat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class RoomEntity {
    private Long roomId;
    private Long firstUserId;
    private Long secondUserId;
    private OffsetDateTime lastChatTime;
    private OffsetDateTime createTime;
    private Boolean deleted;
}

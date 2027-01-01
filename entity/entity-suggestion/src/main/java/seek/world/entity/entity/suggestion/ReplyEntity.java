package seek.world.entity.entity.suggestion;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.OffsetDateTime;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ReplyEntity {
    reply_id
            suggestion_id
    replied_user_id
            reply_admin_id
    reply_text
            create_time
}

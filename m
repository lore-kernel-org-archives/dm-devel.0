Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797906843;
	b=rYd+NaaWYm63nljBpC6Ud8dfr32HXg2+eFm2R0KljJq1AZ51RceNdUQHXBVggi3xNLeT
	 R70Z+bNc1lo02vVODKk4ksIPfps2fSWKPVXKg43RqiSv6b0YE1AucS4RpJwJ1sLj9lT4U
	 T+tr6kk1bqaIhLG5H/8RoKY0SHGCpMhNJA6bo15YHZKprtrzWqBfBUB0Z6blDtPBAO0Nv
	 SV2NlNu6OY4CtbBt96R3tZjAxUtIUdgV0Z9Ytj74u4G8lob7mYFLaGNEOrFJDy0ihnnQK
	 u2bzQhEslWOfsygZAh9a1Qra0rrIsUbtkFAPWLj5vYDbXOcEOdgWDzryT2EGziIeaBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906843;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XCxAta27aeOJ1owct9ZxnaBFQeV7OMgK42v3bNSIYoY=;
	b=49jpgPQMCW/omQwh70D+r0QbUOL7LvwzO3JH2GAJf9OWPt658+y+lzO4JE8XxcVRXhuA
	 yeJZgNnQID3G5Z7YKv2c+22aABrWP1RkQo9KbDYZH3Jqq96rgYIchiOd5pOxO0vBX4TIk
	 Jq1XH/osL8IaDp0tarMLL3YQyDFpaz1eeA/h25NWbdba4L1QZqGS7ycfK0l2O7yVkndlb
	 Ic/CB2RTTZhqQaBvsL9klEIKVDWVtC/P2+VhCCJPEmj80NxaWO8cesP5fyGH6FdcegvuC
	 Q0fNzUyK1/XhNS4hjkzwzDf/wwdfPpxOj9764PpMeC94djfoqq/DWbqOsrXguDPjabg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odFMBWTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C4F606A333;
	Tue, 22 Dec 2026 02:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odFMBWTX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797906843;
	b=qBrkLefO2rAmXeJ1mfQB5oZqaZ5CizMs76dk5Bpa3dFvHHzKRS+rwQc5jrWnbPCbsvUp
	 898O3OokRMe5CYKwdE6NE112wFTmODE/J9fQY+H1z70rmq8yLMfa9Yxao4RV1IwQg2EAD
	 mGclzixNwGMkGQK2C2v2snpWLNswNXCZDSEToUFlIWqq6KUNKGsbRmQw8fO5QhG4TyK3+
	 NTFrLKxAYjAobB0IuNoi5D4+3C8dn6jzbzYcxSiURsR1DXWLM01Xvt0wdAZB71dLLKhRJ
	 KDmeH1ofm3jEdmRcaT/taAzH441wPQm0VBueeHwcRwn+mwVm9uyE0aLi3BSrnDazLHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797906843;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XCxAta27aeOJ1owct9ZxnaBFQeV7OMgK42v3bNSIYoY=;
	b=N/QPZGRvlNWhYi6fJtWs8q7QSAUdQf1vNpU2Ibnrf4/ybEgjBZTEDhUoQNzv40JsHYVR
	 BZGP9xWHqqsg4sWgabS17G6pgPn8GHwRIE3NOnMQ5b2BGQ8itZg5CtfAaGDx1y62h6mUM
	 9inBpFaKBK21mUDD/2DPYN4SQ5PXUrvKwUyca1A8uyuuevvuN5LpTSda5/TmWZHg6Bw9C
	 na3szwkVH/oot3O6sT86uzjZ/SY9onodTpZAXBAf8oiR1+Jr7X8GJ2QS192DfGg3GmhbO
	 fMQYbYjv35QO+iiUsyTM93H8W/RKYtwC/xpqev6zPX5mmzYeN88qrNG+GhIQUdKYBpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF7D21F000D9;
	Tue, 22 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906843;
	bh=XCxAta27aeOJ1owct9ZxnaBFQeV7OMgK42v3bNSIYoY=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=odFMBWTX4LCHSF38X6cleUH4CBaB/xGN4mZEwHY9BAtYA+tWxVd/9kEJ3mTa1Fi/X
	 A/Ll7laEt3nx7tNf7tcCMwkHrZqukFINEBP88efnPI9JYWH4ZV3f8NqeBKN+w+U46s
	 SPb38j5eE5CTBdjJKEFv/zZeCSWFDJO1zNm+PLj1BT0mE74Tsl4qe1LYMbn6+HDrLM
	 QESdA/urN19SPsabeJI0a82Tkd+P2QG1ERyqF7CRrIBG3LQPZ+hWB/jk4GfUvtLGC5
	 K4UPt6D+661F3guaFQ+YU6yzgCVb4GTDYgjDLzvyX3WFJWtd8KqrxD6HrfyQ1qACbj
	 b6Jkn+gu/UXMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56B5A565CE;
	Tue, 22 Dec 2026 02:34:02 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] dm snapshot: pin merging snapshot across snapshot_resume()
Date: Tue, 22 Dec 2026 10:34:01 +0800
Message-ID: <20261222023401.412-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797906841; l=4640;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=gS5nm+VK3jU+gPZk9Rkl7c1lXZVCMUS3s4UVl813LR8=;
 b=gZmH1WHF1u8n2SkJ0nk3M2nAdTNLvTMPybYgyzTJV/5yXp9S/HSLxQCpQaL5h5zz01giC1U8S
 yQSC6BFLG99Bpa5RKcJFn4hDjCTHONIOjTOY06fdM5lr/jYzOrb5egU
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In snapshot_resume(), when no snapshot-origin target is registered for the
origin device, __find_snapshots_sharing_cow() is called under
down_read(&_origins_lock) to look up a merging snapshot (snap_merging).
snapshot_resume() then calls dm_hold(origin_md) and releases _origins_lock
before calling dm_internal_suspend_fast(origin_md) and dereferencing
snap_merging (testing RUNNING_MERGE, and potentially calling stop_merge()
and start_merge()).

However, dm_hold(origin_md) only pins struct mapped_device and does not
prevent a concurrent table teardown (such as DM_TABLE_CLEAR destroying an
inactive snapshot-merge table, DM_TABLE_LOAD + DM_DEV_SUSPEND swapping out
an active snapshot-merge table, or a failing snapshot_ctr() unwinding via
unregister_snapshot()) from running snapshot_dtr() / unregister_snapshot()
and freeing snap_merging while snapshot_resume() still holds a raw pointer
to it.

This triggers a slab-use-after-free in snapshot_resume():

  BUG: KASAN: slab-use-after-free in snapshot_resume+0x2a4/0x1230
  Read of size 8 at addr ffff888010008b60 by task dmsnap_qa_test/104
  ...
  Allocated by task 103:
   snapshot_ctr+...
   dm_table_add_target+...
   table_load+...
  Freed by task 103:
   kfree+...
   snapshot_dtr+...
   dm_table_destroy+...
   table_clear+...

Pin snap_merging with a per-snapshot reference count (resume_users) while
still holding _origins_lock in snapshot_resume(), and drop that reference
after dm_internal_resume_fast(origin_md) completes (and before
dm_put(origin_md)). In unregister_snapshot(), after removing the snapshot
from the origin list and releasing _origins_lock, drop the initial
reference and wait on resume_done until all active snapshot_resume()
callers have finished using the snapshot.

Also clear snap_merging whenever origin_md is cleared (self-resume or
dm_hold() failure) so the reference count is only taken when origin_md is
held.

Fixes: 09ee96b21456 ("dm snapshot: suspend merging snapshot when doing exception handover")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/md/dm-snap.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-snap.c b/drivers/md/dm-snap.c
index 000000000000..111111111111 100644
--- a/drivers/md/dm-snap.c
+++ b/drivers/md/dm-snap.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/completion.h>
 #include <linux/device-mapper.h>
 #include <linux/delay.h>
 #include <linux/fs.h>
@@ -15,6 +16,7 @@
 #include <linux/list_bl.h>
 #include <linux/mempool.h>
 #include <linux/module.h>
+#include <linux/refcount.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/log2.h>
@@ -80,6 +82,13 @@ struct dm_snapshot {
 
 	atomic_t pending_exceptions_count;
 
+	/*
+	 * Pin snapshot against teardown while snapshot_resume() operates
+	 * on a merging snapshot outside _origins_lock.
+	 */
+	refcount_t resume_users;
+	struct completion resume_done;
+
 	spinlock_t pe_allocation_lock;
 
 	/* Protected by "pe_allocation_lock" */
@@ -619,6 +628,9 @@ static void unregister_snapshot(struct dm_snapshot *s)
 	}
 
 	up_write(&_origins_lock);
+
+	if (!refcount_dec_and_test(&s->resume_users))
+		wait_for_completion(&s->resume_done);
 }
 
 /*
@@ -1316,6 +1328,8 @@ static int snapshot_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 	s->snapshot_overflowed = 0;
 	s->active = 0;
 	atomic_set(&s->pending_exceptions_count, 0);
+	refcount_set(&s->resume_users, 1);
+	init_completion(&s->resume_done);
 	spin_lock_init(&s->pe_allocation_lock);
 	s->exception_start_sequence = 0;
 	s->exception_complete_sequence = 0;
@@ -2248,11 +2262,17 @@ static void snapshot_resume(struct dm_target *ti)
 		if (snap_merging)
 			origin_md = dm_table_get_md(snap_merging->ti->table);
 	}
-	if (origin_md == dm_table_get_md(ti->table))
+	if (origin_md == dm_table_get_md(ti->table)) {
 		origin_md = NULL;
+		snap_merging = NULL;
+	}
 	if (origin_md) {
-		if (dm_hold(origin_md))
+		if (dm_hold(origin_md)) {
 			origin_md = NULL;
+			snap_merging = NULL;
+		} else if (snap_merging) {
+			refcount_inc(&snap_merging->resume_users);
+		}
 	}
 
 	up_read(&_origins_lock);
@@ -2282,6 +2302,8 @@ static void snapshot_resume(struct dm_target *ti)
 		if (must_restart_merging)
 			start_merge(snap_merging);
 		dm_internal_resume_fast(origin_md);
+		if (snap_merging && refcount_dec_and_test(&snap_merging->resume_users))
+			complete(&snap_merging->resume_done);
 		dm_put(origin_md);
 	}
 
-- 
2.43.0



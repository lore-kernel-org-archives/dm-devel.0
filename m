Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328065;
	b=QYSChw3oAeWrhMKoXWLoSPi+L6bRsqAqeGGyFmL943EEoc8CnM/XZgp//dTXC2kH+UWZ
	 oMtksHq+ZV7IR07dvRPlflPK2XIZkkpYV5KP3MrudziwXUJqSmSIxVM+LqurBCqciXlWS
	 0wOso7W75rbpDAWqV6INt5rtepL7JM2mMG6+Y8eCOp9tsjrQz8MvFcB193pRo2tmKT+hC
	 18Ddol02vKKbuWHRtxgr7LhoQojdXdobE8n0VwQifBn40twNDX+FWJ3/LSEVmML7GkC8k
	 x7Ym2AD/gLyCZoKXrkbeD+0XAM5C/yOy4L/qzKkwXYc9wRySrMqs7VeHEDEhRvkVR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328065;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6K8IsjW0xzRe4CqWYJssZ1xj6JH4lM9JIPbcPCNWjsg=;
	b=eY5/iz7poPImy0sEvl96IUIMyFKy7PfuOUZfKFpbvHRNyr+cuqRWhcQUQi+QHKr3Ji17
	 tI8dZypP9d1WktfHyQbL85aHVRKDpURdmSoSBpQV0muiKE3RXxcdhBCEt2UWDseLUohVk
	 +5lpuHKYKgsZGne2TxjMEPHkPyzF+J9IRFme9aiQXw9jCuPknloD442n7tjgA9L1wxaYz
	 WHQJcf918PvCWPw1Kv1jcp0Lg05o2hWfTU8vI+iyLdQ4H7uN+x5DkDM4PtrgV7hXcDLle
	 13dxbeLW1lTBfulJw/r+6PuF4PJk/N2IyeI5S+xT4KVOJgy5+i9xoU42UZyrZNhX60g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y83Gz5Qf;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647C2606A31F
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 09:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y83Gz5Qf
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328060; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=6K8IsjW0xzRe4CqWYJssZ1xj6JH4lM9JIPbcPCNWjsg=;
	b=Y83Gz5QfCsQiW706PQkI/ngH2VBjewyeZ6GzVJspSMiGY+hkkRIjG7vreeZy+hqdmjFG99Xe1UKZnR4HlIDVPRvUZLk4S+a/GnACiAXdd15OfS84iMaaTMt6nEqN2s15V4r3g56ugQDbodXztJOzZAwW4/o9WX69EsSQQyShNmc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R551e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNLx_1797328059;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNLx_1797328059 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:39 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y 02/17] md: Don't ignore suspended array in md_check_recovery()
Date: Tue, 15 Dec 2026 17:47:22 +0800
Message-Id: <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yu Kuai <yukuai3@huawei.com>

[ Upstream commit 1baae052cccd08daf9a9d64c3f959d8cdb689757 ]

mddev_suspend() never stop sync_thread, hence it doesn't make sense to
ignore suspended array in md_check_recovery(), which might cause
sync_thread can't be unregistered.

After commit f52f5c71f3d4 ("md: fix stopping sync thread"), following
hang can be triggered by test shell/integrity-caching.sh:

1) suspend the array:
raid_postsuspend
 mddev_suspend

2) stop the array:
raid_dtr
 md_stop
  __md_stop_writes
   stop_sync_thread
    set_bit(MD_RECOVERY_INTR, &mddev->recovery);
    md_wakeup_thread_directly(mddev->sync_thread);
    wait_event(..., !test_bit(MD_RECOVERY_RUNNING, &mddev->recovery))

3) sync thread done:
md_do_sync
 set_bit(MD_RECOVERY_DONE, &mddev->recovery);
 md_wakeup_thread(mddev->thread);

4) daemon thread can't unregister sync thread:
md_check_recovery
 if (mddev->suspended)
   return; -> return directly
 md_read_sync_thread
 clear_bit(MD_RECOVERY_RUNNING, &mddev->recovery);
 -> MD_RECOVERY_RUNNING can't be cleared, hence step 2 hang;

This problem is not just related to dm-raid, fix it by ignoring
suspended array in md_check_recovery(). And follow up patches will
improve dm-raid better to frozen sync thread during suspend.

Reported-by: Mikulas Patocka <mpatocka@redhat.com>
Closes: https://lore.kernel.org/all/8fb335e-6d2c-dbb5-d7-ded8db5145a@redhat.com/
Fixes: 68866e425be2 ("MD: no sync IO while suspended")
Fixes: f52f5c71f3d4 ("md: fix stopping sync thread")
Cc: stable@vger.kernel.org # v6.7+
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/r/20240201092559.910982-2-yukuai1@huaweicloud.com

[yunye: 6.6 md_check_recovery() uses is_md_suspended() after the
 MD_ALLOW_SB_UPDATE block; dropped that early return, kept the block.]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 860131166997..414eee2953bb 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -9520,9 +9520,6 @@ void md_check_recovery(struct mddev *mddev)
 		wake_up(&mddev->sb_wait);
 	}
 
-	if (is_md_suspended(mddev))
-		return;
-
 	if (mddev->bitmap)
 		md_bitmap_daemon_work(mddev);
 
-- 
2.19.1.6.gb485710b


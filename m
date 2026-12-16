Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415490;
	b=CPdhka4JbomfrN7kFASTEArpA9nMX6bCbDT1CGnQMNZh8MhzGX2Hf00JmVMbM4Zxgsq2
	 S2VGq8grBtcUimoWr2fe5AwYDS+xGPVNpLafc1oG5mCLdG5bbtLQRZxUC7MY9TZ0t3enZ
	 yOgSQeV3ojZ2xP/NkikJw/DQIN/pkNfYi/97O20zz6pTlKDfEfoRDMmHio0rSvjteYntR
	 doydvC3pvbXRZc0VdrksKDlc4jxBLkFJvM3+UZLONVzgohLCdE7hkgSUEup59Hy3pzf6Y
	 IQrPmHqtMYq6Y3QZNnHQqfQcOxCnEj9epq27J00tm4BbbaPS4P7BEYs8Cdp18qebLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415490;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3wksLUSe/A6/7weMUq36JFkIU16BWlbOBCRHtnOyHZg=;
	b=gvxD9gOFr/RgvBp04QyAOGtRYMU2tqsdJA+wYNhQZC9icj6ymCJmRgr3Xtq+dBW3uASv
	 nvtUpfA1xsrjKnzG1VDoGQKsYmF8uWZkoeBjqrkXGFVf4BoBwkOwUIF7Lrgwb32XvjSdC
	 9Z2xuei/psF9Pi2EfsOluyGWtxAU1gedPaswST39GIeb0UY9xu1P0oUh5vv6j6wAwucVO
	 LR31BsCEg4Vz6VHfULLkBdH2QrcuaHgrIgqQHXTP86VaaC17ROocAl6GVVYadkInwt8zk
	 7OMfZYXkql+q+dttjJzCNr5CTK1ff/a6PfW92t4EADPJebxlSpyvqnJZuNIRho8Iv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=r15HAgRW;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B31F60A2636
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B31F60A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=r15HAgRW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415487; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=3wksLUSe/A6/7weMUq36JFkIU16BWlbOBCRHtnOyHZg=;
	b=r15HAgRWxJKbBaULJknH2jK7SXzqYuL8ootw8zyd8YrKtc1Jx1qYu/bn5QOdni8mwI5EpARC+vLm/XRiKITrokyhHCTN9/w+G2wlaua7Uzxq9i+4nYS1z5B86+sYkFZqQd5aOkFr2sxkqSpiRhWkvZrRUAYfGcd9lDrmEw8236g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHXz2LW_1797415485;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2LW_1797415485 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:45 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org,
	linux-raid@vger.kernel.org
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
	Sasha Levin <sashal@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	yunye.zhao@linux.alibaba.com,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y v2 16/19] md: wake raid456 reshape waiters before suspend
Date: Wed, 16 Dec 2026 18:04:31 +0800
Message-Id: <aceb377b3045b2bbc6f439e699544d72e3f6c341.1797408898.git.yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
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

From: Yu Kuai <yukuai@fnnas.com>

[ Upstream commit cf86bb53b9c92354904a328e947a05ffbfdd1840 ]

During raid456 reshape, direct IO across the reshape position can sleep
in raid5_make_request() waiting for reshape progress while still
holding an active_io reference. If userspace then freezes reshape and
writes md/suspend_lo or md/suspend_hi, mddev_suspend() kills active_io
and waits for all in-flight IO to drain.

This can deadlock: the IO needs reshape progress to continue, but the
reshape thread is already frozen, so the active_io reference is never
dropped and suspend never completes.

raid5_prepare_suspend() already wakes wait_for_reshape for dm-raid. Do
the same for normal md suspend when reshape is already interrupted, so
waiting raid456 IO can abort, drop its reference, and let suspend
finish.

The mdadm test tests/25raid456-reshape-deadlock reproduces the hang.

Fixes: 714d20150ed8 ("md: add new helpers to suspend/resume array")
Link: https://lore.kernel.org/linux-raid/20260327140729.2030564-1-yukuai@fnnas.com/
Signed-off-by: Yu Kuai <yukuai@fnnas.com>

[yunye: added the wakeup to both 6.6 suspend paths (void mddev_suspend()
 and __mddev_suspend()); the waitqueue is wait_for_overlap in 6.6.]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 086686baf1a6..804fd3660565 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -466,6 +466,16 @@ void mddev_suspend(struct mddev *mddev)
 	set_bit(MD_ALLOW_SB_UPDATE, &mddev->flags);
 	percpu_ref_kill(&mddev->active_io);
 
+	/*
+	 * RAID456 IO can sleep in wait_for_overlap while still holding an
+	 * active_io reference. If reshape is already interrupted or frozen,
+	 * wake those waiters so they can abort and drop the reference instead
+	 * of deadlocking suspend.
+	 */
+	if (mddev->pers && mddev->pers->prepare_suspend &&
+	    reshape_interrupted(mddev))
+		mddev->pers->prepare_suspend(mddev);
+
 	wait_event(mddev->sb_wait, percpu_ref_is_zero(&mddev->active_io));
 	clear_bit_unlock(MD_ALLOW_SB_UPDATE, &mddev->flags);
 	wait_event(mddev->sb_wait, !test_bit(MD_UPDATING_SB, &mddev->flags));
@@ -527,6 +537,17 @@ int __mddev_suspend(struct mddev *mddev, bool interruptible)
 	}
 
 	percpu_ref_kill(&mddev->active_io);
+
+	/*
+	 * RAID456 IO can sleep in wait_for_overlap while still holding an
+	 * active_io reference. If reshape is already interrupted or frozen,
+	 * wake those waiters so they can abort and drop the reference instead
+	 * of deadlocking suspend.
+	 */
+	if (mddev->pers && mddev->pers->prepare_suspend &&
+	    reshape_interrupted(mddev))
+		mddev->pers->prepare_suspend(mddev);
+
 	if (interruptible)
 		err = wait_event_interruptible(mddev->sb_wait,
 				percpu_ref_is_zero(&mddev->active_io));
-- 
2.19.1.6.gb485710b


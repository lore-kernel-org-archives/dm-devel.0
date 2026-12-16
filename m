Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415486;
	b=qC57XKNq2cR2Ca5VCstDv3VgabxDs5JIDWhYzuiOnw9l254QwZ7huWoT4X0IvyHBGE0B
	 BVzt6lePj6qhTqbaeGLGzFJqR2HEEY0/tGzwMQ/wQEPi5C8ROlryTQLM3keGWZ7l+S8Zs
	 TzEhGHXPN5hWzVzBRjRxOM72HVxRcKSBgaxLtdYrBsJpvnzklsOzxZPIhEFrp+tfUtFmz
	 8UAPfB2I/V38lWMJi5t9KD9ykGicthzFdb/liDUjC9zk0mcQAYBz5GvTK+M6AbWcYuG/S
	 tuFeAt38UBgYZ1YqPfacEtI1vcPP2CAGNpoG/RRuQEllbIeI0cyoKhOJOClbm/yphgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415486;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hCMQOLm709pseU0wKSeB0yHsz3cTVG/WcqOW61ebcY=;
	b=1qlSEexUnZgkMWXm89UQZw0zjugjnuFRIuil6zLy4CDjkLW478D3O0xbhrBdjqhYQz7d
	 MoHCe1TVP07D141tUPdS2mIsoBOfKQByy6YgHDQRwuFHDAfpwFF5W34HGekWpyG4gE+Lw
	 IPYjvbXPrcDd9vrLsno3DJrXFIdvnFRsKVzcegVgjaNAtAhesJHlRLWp3bbyix6js9NMf
	 Y6qEBLc+mh7QnXvzB853XC8z9/s7tJibzLh5Z/yHiT5yyOP7ANw86Q0LrdaBo7PWEPFrr
	 Fbcw48hCsB5fCuw/4gAJECf9HyMop6BhGu0OI3mnplauslxnv4UXjCfuAVgQxgL6iVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UYJgLoTp;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B95B606A321
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B95B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UYJgLoTp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415476; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=6hCMQOLm709pseU0wKSeB0yHsz3cTVG/WcqOW61ebcY=;
	b=UYJgLoTpaKNA0DH8JpRUIbqMMCbe4qmyBua++ihSmUI6s0wvXy/HNZt7t1M/f+bV+HtK6aJn7OjEeJWUIU5zJlB73r+2/riGWVtuoqpff+g0Zp+Tde2z6jUeQBB4FzCHzZM82Ea6Qihjwnollb7bX1pzb0djvuE1e3eyORju+q8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHXz2Hj_1797415474;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2Hj_1797415474 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:34 +0800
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
Subject: [PATCH 6.6.y v2 00/19] md/dm-raid: fix reshape/suspend regressions
Date: Wed, 16 Dec 2026 18:04:15 +0800
Message-Id: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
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

6.6.y picked up the md sync-thread and suspend/resume reworks on
2026-10-21 (a17d1bca5aba, 2284eab166f2, 2ad6c244d65a, 863b9b7be824),
bringing the dm-raid456 reshape IO hang and suspend/stop deadlocks that
upstream fixed in a "Cc: stable # v6.7+" series. 6.6.y was skipped then
for lack of the prerequisites; backport them now.

v2, addressing Sasha's review:
 - 05/06 backport 897c62a1cae6 + db5e653d7c9f to run check_reshape() from
   md_start_sync() (kworker) instead of raid5d, so resize_chunks() no
   longer calls mddev_suspend() from raid5d (the WARN/active_io deadlock).
   b42cd7b3a20d (quiesce) is unnecessary once check_reshape() is off
   raid5d, and is omitted to keep mddev_suspend()'s memalloc noio scope.
 - 18 gates the dm requeue on MD_DM_SUSPENDING: 6.6 md_write_start() is
   still bool (no 03e792eaf18e), so only the STRIPE_WAIT_RESHAPE wait is
   requeued to dm, avoiding the spurious BLK_STS_IOERR.
 - 19 (unchanged from v1) is a stable-only patch taking just the bi_status
   clearing from the llbitmap feature commit 661102bb87e4 (6.6 has no bio
   split infra).

v1: https://lore.kernel.org/all/20261215094737.97638-1-yunye.zhao@linux.alibaba.com/

The bi_status clearing (19) is also needed on 6.18.y/6.12.y and will be
sent there first.

This series backports the upstream fixes with minimal 6.6 adaptations,
documented in per-patch [yunye: ...] notes; a few patches exceed 100
lines.

Tested on 6.6.165 + this series vs vanilla 6.6.165 (QEMU, KASAN,
LVM2 2.03.31): shell/lvconvert-raid-reshape.sh hangs on baseline and
passes with the series; a freeze-reshape + cross-position IO probe fails
with -ENOMEM without patch 19 and completes with it; the
STRIPE_WAIT_RESHAPE path is exercised with no KASAN reports.

Thanks,
Yunye

Benjamin Marzinski (3):
  dm-raid: Fix WARN_ON_ONCE check for sync_thread in raid_resume
  md/raid5: Fix UAF on IO across the reshape position
  dm-raid: only requeue bios when dm is suspending

Yu Kuai (15):
  md: cleanup pers->prepare_suspend()
  md: Don't ignore suspended array in md_check_recovery()
  md: Don't ignore read-only array in md_check_recovery()
  md: Make sure md_do_sync() will set MD_RECOVERY_DONE
  md: factor out a helper to choose sync action from md_check_recovery()
  md: delay choosing sync action to md_start_sync()
  md: Don't register sync_thread for reshape directly
  md: don't clear MD_RECOVERY_FROZEN for new dm-raid until resume
  md: export helpers to stop sync_thread
  md: add a new helper reshape_interrupted()
  dm-raid: really frozen sync_thread during suspend
  md/dm-raid: don't call md_reap_sync_thread() directly
  dm-raid: add a new helper prepare_suspend() in md_personality
  dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io
    concurrent with reshape
  md: wake raid456 reshape waiters before suspend

Yunye Zhao (1):
  md/raid5: clear bio status after waiting for reshape

 drivers/md/dm-raid.c |  98 ++++++++++++----
 drivers/md/md.c      | 272 +++++++++++++++++++++++++++++--------------
 drivers/md/md.h      |  34 +++++-
 drivers/md/raid10.c  |  16 +--
 drivers/md/raid5.c   |  92 +++++----------
 5 files changed, 328 insertions(+), 184 deletions(-)

-- 
2.19.1.6.gb485710b


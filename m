Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962359;
	b=zptULgj0Up0ycvnwBDwq9xEPfppG/tD/uO4D45GwvR2BOU2sJhm4TeITylbxW7qH46fu
	 HDiESv56Yv6MWf1xzYmZhB4hcqNMeRTpzfuCFBaZIQS8MV5pogu71Gbx5f2IVx+pxU9g9
	 4it+taxAyIiQ73tUg5I2zKa68srNqOOpBcH7oaoHxqAzH3W6Ta4AH6z7P49p27r9YEKiH
	 JyrBmzGK5xHq84iloyOdYAxrUEpZWE5fXe61hPXx9X461QxbAIHgSkSFf9GI0/N4atd7N
	 P2gMyNAYaytwL0ObdxIKBfX92kGYsVCjUOH2gcrA+vbxlR5Nu80f7JbU7lmbgYg3p2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962359;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:cc:Subject:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=r/tn+SdH3wijg4BdGG8G8j0XkBWxgcX5ep0ryqk7eC4=;
	b=MtUvSeyecMb1BRT/XklPT1ZmGp51HmXBI2TO0+X4Q1fZ88VLLzq+r3E/VrUIBM5o09yn
	 XHpfSpK6rhYzTX4WedmUvWccjMg3gh/2hwc73Rep2BwLaOR1vwODzljXWX10jO4xhfay5
	 qqvcEcoRmAPay7t0RfYtkVrN0JWsl9he2Q/0ryDB1dCvohdmVyJG2UyVqFxtnHnBvlW75
	 4LjsNiHq0vUQT6NiDBvVG/bNEVoCuiTtZ4MYHTcr/Voe/s1c95U7KYdl5vFslj9HSmgee
	 OJvgf19pso/68ACxCFMq8UHoCuvNPTmyi+Bb0FtD1bhJ+ygks9MM7tvLxbEduVsNGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R43BnjAM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE07F606A336
	for <dm-devel@lists.linux.dev>; Tue, 22 Dec 2026 17:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE07F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R43BnjAM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797962357;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=r/tn+SdH3wijg4BdGG8G8j0XkBWxgcX5ep0ryqk7eC4=;
	b=R43BnjAMdRKE+E5jLJIIlyGoUj0xGxpGSr7SC5hKfz155QeATvYfk8mEfwHwBoBiBkXSS6
	yXMZwAobGayFbHtRPwQ8G9qEc8EE6Lz6rBvUJMzNFt1s35lvsFlkBAp6Rhg5mV3mnp7GnM
	UXbQ6bgXAXEOwioe9qJolEPgwEZpMSM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-52-43yYhRm8MyS_YpSI3B7GRQ-1; Tue,
 22 Dec 2026 17:59:13 +0000
X-MC-Unique: 43yYhRm8MyS_YpSI3B7GRQ-1
X-Mimecast-MFC-AGG-ID: 43yYhRm8MyS_YpSI3B7GRQ_1797962350
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7C7C8180048E;
	Tue, 22 Dec 2026 17:59:08 +0000 (UTC)
Received: from mpatocka-thinkpadx1carbongen12.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B32051956086;
	Tue, 22 Dec 2026 17:59:00 +0000 (UTC)
Date: Tue, 22 Dec 2026 18:58:58 +0100 (CET)
From: Mikulas Patocka <mpatocka@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
cc: Alasdair Kergon <agk@redhat.com>, 
    Alexander Ivanov <alexander.ivanov@virtuozzo.com>, 
    Anvik Loitongbam <permissiontogallop@gmail.com>, 
    Baek Kyu Kim <pocj8ur4in@gmail.com>, Ben Cressey <ben@cressey.dev>, 
    Benjamin Marzinski <bmarzins@redhat.com>, 
    Daejun Park <daejun7.park@samsung.com>, "Denis V. Lunev" <den@openvz.org>, 
    Genjian Zhang <zhanggenjian@kylinos.cn>, 
    Hristos Nenkov <nenkov2004@gmail.com>, 
    Chris Wiseman <chriswiseman@google.com>, Jake Joyner <jake@jakejoyner.com>, 
    Kyrylo Biryuk <illofspeed@gmail.com>, 
    Louis Thiery <thiery.louis@gmail.com>, Mike Snitzer <snitzer@kernel.org>, 
    Ming-Hung Tsai <mtsai@redhat.com>, Qiliang Yuan <qiliang.yuan@linux.dev>, 
    Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
    Ruiqiang Hao <haoruiqiang@kaihong.com>, 
    Sarthak Kukreti <sarthakkukreti@google.com>, Shuai Liu <847807867@qq.com>, 
    tongzhiwei <tongzhiwei@cmss.chinamobile.com>, 
    Vasiliy Kovalev <kovalev@altlinux.org>, 
    Wesley Atwell <atwellwea@gmail.com>, Yang Luohan <ylh440104@gmail.com>, 
    Yingjie Wang <x-professor@outlook.com>, dm-devel@lists.linux.dev
Subject: [git pull] device mapper changes for 7.5
Message-ID: <8f13d2f5-6725-7a50-a4b2-0b2e38ce9801@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: v3xmPZVXa-Ug5IzqauB-eJgUqeBovqjrn97hB-84Ohg_1797962350
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII

Hi Linus

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/device-mapper/linux-dm.git tags/for-7.5/dm-changes

for you to fetch changes up to ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe:

  dm: freeze the devices list of a complete table (2026-12-10 17:13:18 +0100)

Please, pull. Thanks.

Mikulas

----------------------------------------------------------------
dm:
 - fix kasan warning on request-based table without any devices
 - fix max_hw_discard_sector hint
 - fix a bug in bio polling - clear REQ_DM_POLL_LIST
 - simplify accounting of open devices

dm-stats:
 - avoid cumulative rounding errors

dm-delay:
 - support sub-tick delays

dm-verity:
 - reduce per-device memory consumption
 - use unique slab cache names
 - export the workqueue to sysfs
 - fix too large shift on extremely large device

dm-log-writes:
 - fix flush logging

dm-integrity:
 - fix NULL pointer dereference if the attacker sets the flag
   SB_FLAG_RECALCULATING in the superblock
 - skip the superblock reread in recovery mode
 - don't mark the bitmap clean if the device failed

dm-inlinecrypt:
 - emit key type as an optional table argument

dm-unstripe:
 - fix KASAN warning due to unterminated string

dm-zoned:
 - fix NULL pointer dereference when the superblock is not valid
 - keep polling for idle reclaim after a reclaim pass
 - check the metadata zones before recovering a metadata set

dm-raid:
 - clear MD_RECOVERY_WAIT on reshape setup failure

dm-thin:
 - remove two synchronize_rcu calls and replace them with kfree_rcu
 - fix kasan warning if we remove thin devices concurrently
 - don't treat lookup I/O errors as unused devices
 - fix misbehavior if create_snap fails

dm-pcache:
 - fix table reporting a different option than what was specified in the
   constructor
 - fix use-after-free on device unload
 - add a config dependency on FS_DAX

dm-crypt:
 - fix NULL pointer dereference on invalid arguments
 - fix oops on too short key

dm-snap:
 - fix double free on memory allocation error

dm-era:
 - fix use-after-free on unload
 - return an error to messages if the device is suspended
 - construct the target in suspended state

dm-persistent-data:
 - don't scan the bitmaps twice if there is not enough space
 - fix invalid calls to vt->inc and vt->dec
 - fix reference underflow if __shadow_block failed
-----BEGIN PGP SIGNATURE-----

iIoEABYKADIWIQRnH8MwLyZDhyYfesYTAyx9YGnhbQUCayqyNBQcbXBhdG9ja2FA
cmVkaGF0LmNvbQAKCRATAyx9YGnhbfy0AQDan0Ht9l4bUnKZvSVlvmT6aN/BiSS4
YMEA+RtIFwdtTgD+JQLE0CWIo8QswhiC+nrjS0TadERKqMBqXfi1U/vCVQM=
=6Aq3
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Alexander Ivanov (1):
      dm table: don't inherit live table's type for request-based tables

Anvik Loitongbam (1):
      dm-inlinecrypt: emit key type as an optional table argument

Baek Kyu, Kim (1):
      dm-stats: Avoid cumulative rounding in time conversion

Ben Cressey (1):
      dm-crypt: check the tcw key size before setting the key

Benjamin Marzinski (1):
      dm: set max_hw_discard_sector hints from max_discard_sectors

Chris Wiseman (1):
      dm-verity: use bdev_rw_virt() in verity_recheck()

Daejun Park (1):
      dm-log-writes: log earlier flushes' writes when a later flush completes

Denis V. Lunev (3):
      dm persistent data: put back the reference a failed shadow dropped
      dm era: refuse metadata rpcs once the target is suspended
      dm era: construct the target suspended

Genjian Zhang (2):
      dm-integrity: skip the superblock reread in recovery mode
      dm-integrity: don't mark the bitmap clean on a failed target

Hristos Nenkov (1):
      dm raid: Clear MD_RECOVERY_WAIT on reshape setup failure

Jake Joyner (1):
      dm-verity: fix shift-out-of-bounds and overflow in hash level sizes

Kyrylo Biryuk (1):
      dm zoned: keep polling for idle reclaim after a reclaim pass

Louis Thiery (1):
      dm: clear REQ_DM_POLL_LIST on embedded clone bio

Mike Snitzer (1):
      dm-delay: do not round a short delay up to the next timer tick

Mikulas Patocka (2):
      dm persistent data: use the "end" value in sm_ll_find_common_free_block
      dm persistent data: fix invalid calls to vt->inc and vt->dec

Ming-Hung Tsai (5):
      dm thin metadata: don't treat a device id lookup error as unused
      dm thin metadata: don't remove nonexistent details if create_snap fails
      dm: build the table's device set in dm_table_complete()
      dm: keep one dm_dev_internal per device and mode
      dm: freeze the devices list of a complete table

Qiliang Yuan (3):
      dm thin: drop the grace period from thin_ctr()
      dm thin: keep a thin on active_thins until its last reference is dropped
      dm thin: free thins with kfree_rcu() instead of waiting in thin_dtr()

Ronnie Sahlberg (1):
      dm era: stop the worker before closing the metadata

Ruiqiang Hao (2):
      dm-pcache: print a re-loadable "data_crc" option in the table status
      dm-pcache: depend on FS_DAX, not just DEV_DAX

Sarthak Kukreti (1):
      dm-verity: export verify_wq to sysfs

Shuai Liu (1):
      dm snap: clear pointers in alloc_area() error paths

Vasiliy Kovalev (3):
      dm-unstripe: terminate the status string for STATUSTYPE_INFO
      dm zoned: fix NULL pointer dereference in dmz_load_sb()
      dm-verity: give each FEC buffer slab cache a unique name

Wesley Atwell (1):
      dm crypt: reject an integrity option without a profile delimiter

Yang Luohan (1):
      dm-integrity: reject recalculation when recalc_wq was never allocated

Yingjie Wang (3):
      dm zoned: fix invalid free when reading a tertiary superblock fails
      dm zoned: check the metadata zones before recovering a metadata set
      dm zoned: fix the search for the secondary superblock

tongzhiwei (1):
      dm-pcache: fix use-after-free of cache segments on teardown

 .../admin-guide/device-mapper/dm-inlinecrypt.rst   |   4 +-
 .../admin-guide/device-mapper/log-writes.rst       |   6 +
 drivers/md/dm-cache-target.c                       |   2 +-
 drivers/md/dm-clone-target.c                       |   2 +-
 drivers/md/dm-core.h                               |  12 ++
 drivers/md/dm-crypt.c                              |  16 +-
 drivers/md/dm-delay.c                              |  25 ++-
 drivers/md/dm-era-target.c                         |  19 ++-
 drivers/md/dm-inlinecrypt.c                        |   9 +-
 drivers/md/dm-integrity.c                          |  24 ++-
 drivers/md/dm-ioctl.c                              |  15 +-
 drivers/md/dm-log-writes.c                         |  30 ++++
 drivers/md/dm-pcache/Kconfig                       |   1 +
 drivers/md/dm-pcache/cache.c                       |   4 +-
 drivers/md/dm-pcache/cache.h                       |   2 +
 drivers/md/dm-pcache/dm_pcache.c                   |   7 +-
 drivers/md/dm-raid.c                               |  10 +-
 drivers/md/dm-snap-persistent.c                    |   2 +
 drivers/md/dm-stats.c                              |  19 +--
 drivers/md/dm-table.c                              | 178 +++++++++++----------
 drivers/md/dm-thin-metadata.c                      |  10 +-
 drivers/md/dm-thin.c                               |  61 ++++---
 drivers/md/dm-unstripe.c                           |   1 +
 drivers/md/dm-verity-fec.c                         |   6 +-
 drivers/md/dm-verity-target.c                      |  53 +++---
 drivers/md/dm-verity.h                             |   3 +-
 drivers/md/dm-zoned-metadata.c                     |  51 +++---
 drivers/md/dm-zoned-reclaim.c                      |   5 +-
 drivers/md/dm.c                                    |  26 ++-
 drivers/md/dm.h                                    |  18 +--
 drivers/md/persistent-data/dm-array.c              |   6 +-
 drivers/md/persistent-data/dm-space-map-common.c   |   2 +-
 .../md/persistent-data/dm-transaction-manager.c    |  13 +-
 33 files changed, 374 insertions(+), 268 deletions(-)


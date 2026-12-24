Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129235;
	b=a2mfxAMEMAHeZ8n2l0gLlmnkPaE+S5Q+0csSRoCZD9664oOa0zThDmeD7b/dam/3D5gI
	 7h3Ss2mTrJugwg7UDz84mQWz+9GZhqmbMk9y21QWULddPLCNZmURx79Lc4PclS+dAxLAk
	 jk+LJtMZBHXSjFcJv0FEZYzYPYUK8gYQ+nIxSrdVtfQsT35vH+LJYDbXEzpsllZU7oAsS
	 UtnJQMyvq9UB6TLi/lmiK/3TLp3kWgTn2qnMNJGEI+621QY5kMTwNIxohl6IdCrYXoOdl
	 MO/m1bzT2dZ27rXOD/ifhS6ZedgaK0QXPII3gpFhaEDi1cANmIMSrBLSbS43QrbiZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129235;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=j79qfI2jSDSRsmKHhE4fDaIyXA/Kd7BlTGpMPOgrBJg=;
	b=KxIik8uWZ6WBd5VPSFBSGBlM6ibq/eadfSvRFoH4CrMsKcoQUiXNbnEjIxvY4iYl9re7
	 6D75O+V3tQdqwXuxJcWf2ZGoPM5mpn22EI2tMZ1t+ZCkcDgz3g5YlS9gghpCIogiDtSn6
	 Gw2WiygvZxgPk8MA0XkbG8ANKQWetcSuYwLg5Kx1XgxSEagRVJAQUisPQDxIuIMMRm6H/
	 m7vUojXeVgDn8m+ILb5oVJJfXuL01FdLo+HsZx+bdWURGW0fWBz7ZPvFdhhgMOIf99qWX
	 dPEqeM92PolB7h5YtyRHSbqm4McFNyy5JSE2BaX/R6TBe7y/o74yPg19BVwYP+n8qYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83971606A31F
	for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 16:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83971606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8667863cdddso2961238a34.1
        for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 08:20:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798129234; x=1798734034;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j79qfI2jSDSRsmKHhE4fDaIyXA/Kd7BlTGpMPOgrBJg=;
        b=PR6rmwN3glsLyJQC5Y1TRe3RtGRH/lYED4fHfke1Di7+jI+3vRDFTEArOYiWRMMQpt
         u80IwMr85H+oZt5r7BTEdoG4F8AW93IJB1eZIq/B+4iQ8cE+XI8TOCMXh5X/1a2RLHwF
         j9xLCE1D3l32yd7ttBPmBBZb65SVA1fJScD8A6OzDaMoKzCgs9UExhle03tB6yxBfHmu
         PtPxZm+IrHp3qAY4va8HJPnFAIlSgyBrcGdl82fr8/a1BbFy58Cj+np5ZRGTpdOv6gDk
         7U0seuOAjviVGWarAgPtZIpMYdb/NprLB+QjjADk/UYOx2Lr8mREl+qW0MTQDp42IAFk
         4ssg==
X-Forwarded-Encrypted: i=1; AL+hErFyaplK+merleL4FvdQd/hckru3Oild4HAu5+nHpSbEmYw5+Zg9tw7q+BRqLejZzKIHx3o3j2B7eQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGKQPswREZ4KBOgSWVniYxO+jDmdhx7Kziw22QRfdQIpD016zSP
	DDfGmz2ZOaSv2kzTjJhKgCUAZQubNvLPIe0CDZDdjEphW5ivhRE/3StmGSCtagZcl0OSHkseo2J
	NKJGyNv6bEZQSa7ZKpEvmEuukFSFjP4VbxwlqQLQA5OBdVHhy72PnNhkA0Y8=
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:150c:b0:568:d66f:6327 with SMTP id
 5614622812f47-589a3b9449fmr7962437b6e.51.1798129234518; Thu, 24 Dec 2026
 08:20:34 -0800 (PST)
Date: Thu, 24 Dec 2026 08:20:34 -0800
In-Reply-To: <6b2c84c2.2b5b5d80.356c7.0a21.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d4652.c835f8c0.2fdb71.0014.GAE@google.com>
Subject: Re: [syzbot] [dm?] KMSAN: uninit-value in _find_first_zero_bit
From: syzbot <syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com>
To: agk@redhat.com, bmarzins@redhat.com, dm-devel@lists.linux.dev, 
	iliastsi@arrikto.com, linux-kernel@vger.kernel.org, mpatocka@redhat.com, 
	ntsironis@arrikto.com, snitzer@kernel.org, snitzer@redhat.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1072c365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=3de65d76e09d6917dd63
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12173753580000

The issue was bisected by AI to:

commit 7431b7835f554f8608b415a02cf3c3f086309e02
Author: Nikos Tsironis <ntsironis@arrikto.com>
Date:   Wed Sep 11 14:36:40 2019 +0000

    dm: add clone target

reasoning:      https://syzkaller.appspot.com/ai_job?id=2b144054-6679-49ca-8bad-becc918291d3

AI-generated root cause summary:
`dm_clone_metadata_open()` allocates `cmd->region_map` using `kvmalloc()`
instead of `kvzalloc()` (`drivers/md/dm-clone-metadata.c:571`), leaving the
bitmap uninitialized (unlike `dirty_words` and `dirty_regions` in
`__dirty_map_init()`, which use `kvzalloc()`). `__load_bitset_in_core()`
populates bits `0 .. cmd->nr_regions - 1` individually via `__assign_bit()`,
which on x86 executes inline assembly `bts`/`btr` with an input-only `"m"`
operand and no KMSAN unpoisoning (`instrument_write()` only invokes
KASAN/KCSAN), so KMSAN continues to treat the buffer as uninitialized.
Additionally, when `cmd->nr_regions` is not a multiple of `BITS_PER_LONG`, the
trailing padding bits in the last `unsigned long` word are genuinely never
written. When `dm_clone_metadata_open()` subsequently calls
`bitmap_full(cmd->region_map, cmd->nr_regions)` (line 592),
`_find_first_zero_bit()` reads full `unsigned long` words and branches on
`~addr[idx]`, triggering the KMSAN uninit-value report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3de65d76e09d6917dd63

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 7431b7835f55 ("dm: add clone target")

loop0: detected capacity change from 0 to 8192
loop1: detected capacity change from 0 to 2048
loop2: detected capacity change from 0 to 2048
=====================================================
BUG: KMSAN: uninit-value in _find_first_zero_bit+0x111/0x130 lib/find_bit.c:149
 _find_first_zero_bit+0x111/0x130 lib/find_bit.c:149
 find_first_zero_bit include/linux/find.h:391 [inline]
 bitmap_full include/linux/bitmap.h:486 [inline]
 dm_clone_metadata_open+0x9e9/0x1100 drivers/md/dm-clone-metadata.c:592
 clone_ctr+0xd6f/0x1b50 drivers/md/dm-clone-target.c:1829
 dm_table_add_target+0xb42/0x1810 drivers/md/dm-table.c:736
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x69b/0x17a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2212 [inline]
 dm_ctl_ioctl+0x1549/0x1c20 drivers/md/dm-ioctl.c:2234
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0x23c/0x400 fs/ioctl.c:590
 __x64_sys_ioctl+0x97/0xf0 fs/ioctl.c:590
 x64_sys_call+0x302f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:17
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kvmalloc_node_noprof+0x7cb/0x1800 mm/slub.c:7207
 dm_clone_metadata_open+0x26c/0x1100 drivers/md/dm-clone-metadata.c:571
 clone_ctr+0xd6f/0x1b50 drivers/md/dm-clone-target.c:1829
 dm_table_add_target+0xb42/0x1810 drivers/md/dm-table.c:736
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x69b/0x17a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2212 [inline]
 dm_ctl_ioctl+0x1549/0x1c20 drivers/md/dm-ioctl.c:2234
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0x23c/0x400 fs/ioctl.c:590
 __x64_sys_ioctl+0x97/0xf0 fs/ioctl.c:590
 x64_sys_call+0x302f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:17
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

CPU: 1 UID: 0 PID: 6149 Comm: syz-executor223 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================

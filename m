Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195460;
	b=NdoGPIlnXXFbgxEbQUR8T9jG/Lh3FYlW59qIFYLZbT2aM6KiXWtzoBAfyW3ZTS/iZ1mA
	 S+RlGRXnV4Ocri1A7VF8KZz/K6WYsOCKNmIoRTG8b8qfpx/T+YSt9vu4LZWzq+JM6qms2
	 +2T2TxqT4QNhW8pcaIIzpIKZn+oND6MsEzUuJTWBPngkp+3h91wG/qXDNDKzMXc2QdtS8
	 FG+QEm3+gLqhNtZ7UVPYO2V+kja8WBjbZjbj5my4x0I7gw+cUdf4qiPrU5J0IK7luQJBA
	 qwnLvAxjKO4Gr3VRCPSkXCuugd898L9W8PUeOhRxkdq/PLgzUoonQ62JIYVG/z42Y9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
	b=tM8mb3bzsGAcmp59CA28SyT6uzObMy915Ck0CLJcqXOGtgoraGsX2djNhT5GOzGlz3oN
	 Hmv6UI9k1yMCtsF7HBUYImAiDoTk56sYq/8zXSQWGOtMrByuvDufM0M8i/KeU7/g8J0an
	 IdQnXsVv2Cs7o7Cw9/1T0I9eEnXy5FmWrJjJGOFfCeAJuCXgTaES4ZmuNetufmMylapXJ
	 zKHvTbOUPvFYuPkfDi7baMwWjtQpBIcDNzE6CbTv20KeQHggzbJMx66gW6uaO/w80sL2z
	 YFVGwqWrYEzFl5B40iC4lpwC7BpttFyiQu0jGNASYLJi0I5YuZqxY3JFIo4BcGq+Ehg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9pUHkOF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48C0606A322
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 07:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9pUHkOF
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6df5e315bd1so10200008eaf.2
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 23:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195459; cv=none;
        d=google.com; s=arc-20260327;
        b=ZOUZnTjAy9gstdNuVZgk7gJxqL1JYtRLNnEx46T5sfPIvvnrfWCVkWlmT33Fxs247p
         eQGdJtPSTRnvWRbX316Fa+ZnSbXDo8yApDR78VNiMiL8K4Ph/02r92dZz1AhQgFAzPd8
         EE01TyBv6ycJ3WaImJuabRbTnXxEO5UwN8c6q3ZDCbzMWz9Mt+m6KhkyAqvtSESkG6fS
         UMLOV7b7JTM1SFonFdlFAQ+5MdBosbjPtGrWseYKSpgJPnCR4BzKp2lEi29ZnslJQgyx
         az6hqD71AZ+34RpJLvBUgbfQ4gDUJKCBnhtvxCvCARaVr214QmJunnSMDqMDCFjBgRfQ
         Nh+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        fh=71zv4lkbpNjUB5Yw4neaU1+niWsAmA8WDEfHsknR2gk=;
        b=G0NyBE2Q4RSG84M1D+k2Pvuzfn2rpZQGqi4EM8gFOZwb2X68q9vzyObbmf4h4tgAmD
         w88rmbI3fCZTNXy009mpgO7Smb3Q+zyHoABXQhyfyCybQYMcLUKenxF28bdra6higWOh
         4zI8zWFlvKRKir1mYFPBtmfp5JHWABf1ozB4bp4CdvhsJRm4rbfnOjzeLWX7Cq448YBe
         JIOG6oEBPdO7gtjTqfIgGSz4OiueCQGg2rKn8/eMMWDTZIdYfJdJJqkMiamrYgWeqiaV
         JB1C+t/3bK1CQ2ZyZ4MVlpNlq6N7M2hs3ixkjVBtLAfxF8WyQz9A4TpdifnVUw7i6dFQ
         4+bQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195459; x=1796800259; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        b=D9pUHkOF+SAK/+3UszmXXEZk+3VNzIO29hfIEsYY1EltRN8qXkwNoHDKkjrjClJxOL
         DSUe3GvdpWiMu3HQkDYlyV4YuXhRE2Y/nGedLUv/g0kIU5z6zgpOPt6zg8cvweU2/y7y
         2+9Rxr8r1E7wuhRbA0kjFjoDaA+r95XmPRgER890CMvulrCG+DFtdetdMg/+61yRNJur
         m/QtvNo6drYM1F6/ebDqLMwWzXRSRMdqbXgHyn4mRxyaH3v7tSxwfxWXzFOafY4y2Tua
         UhY4eBxV/PiCojtD7fQUG8yGLnNYwtQ1eR43nJ3k8l9zVuCE8IaNHB0RrcUDSn8S5NLD
         9M4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195459; x=1796800259;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        b=yF5bcnR4hmZk/kj65wN+XcAqP0g7u2VhIZ/v++obRUTOGRQ/3JUHZnc8ZrUcbgOLTy
         hXLLcBSinbzQkNpOWk589N1K4ijJh7MRIbAeROA5iyef4a+j4kNqSUvANuMrUmax3i41
         jGjKWTt/gSHn8p/EOHdZPCG+oQfKk25+oFA1RykHog+nBQ5p8UAWcLXWJmq97SpomJKa
         UHTO7Esngu6xvk/32d7PJKcdsrVZsyb/7pVlf4x+7Yoh3Q/noLzdTeAWCyuyVHFXieqh
         gImfpdfIh/00i0rG3yJNcZsR+9J7H74RocNxB+f8joKOQQg9h6ujzx5I27VMlE9R5axM
         G6bQ==
X-Gm-Message-State: APuU4Z+YDn4xzFo+S9tns4ZtDBHOcOVMA0Z4qus/44v1AbYQsnNSTMFa
	KAshSZnUEHgIHN52r36KKgEfmdLa5O3BYFxeXbtUkRr8tcDtKaIJYxyULhnZhExNAFK+CTn6gZY
	yp0r438KH2ZP0LqpCsQ6oOTu0q9w/YDeUOTEg
X-Gm-Gg: AZFdTZfF188ldtfDZfR65+5gShB3j/RN0a1PEnKV+cEtsohy8AVqEaZJNrcGDD6Gukd
	Vpvmme/hbIS7yQSmhL/mnN5SF3+a6wrDtP3X3QFlv3NyUSAaFe+oOW8wNwbK7zM5tm8KfHqqVzB
	+9XQAPu3EQzjVVugsQNJHCY4dulJx1PjvVaOwaYRlbKxLLCJhaiLWF25k38n4ML5IMBhqi2NRwG
	Wa7oRr/YaXO4Qmcc/pcZl7UUy5sg7oIva0fZnLxXYFl8XLeJVeeWfu0z0x4q/7elLr1h/TCsvWR
	VBKe7w1wJp8IXcMbI1PdZMz1n48hvgzJzH1QkNM2Ggh6pTSvXu4PSqi3gminF1eWnlDB9XyNzgt
	qa5GxuINUnZfGPdJECLSQ94Kd5hacuHOSvL84fPVfZ2uFlmkd7YcotJX/M+St63iIN97aH75ADC
	LW04a/L/2ktDL09b5YeE2fnCCkzzBb2FrV72EaAeJEHluKZ86nXjW4
X-Received: by 2002:a05:6820:2226:b0:71a:ff0f:27d3 with SMTP id
 006d021491bc7-71b395d5721mr37953231eaf.68.1796195458466; Tue, 01 Dec 2026
 23:10:58 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5byg5pmT5a6c?= <rabbitrogi@gmail.com>
Date: Wed, 2 Dec 2026 15:10:47 +0800
X-Gm-Features: Aa3M54qNRuMEcmewaclBS9IYyp8ox2Af4BZQFZhyFbpTaoq_s62Tt84mWLyElzI
Message-ID: <CALsN8W8-KKxMpr78_Qd9J5tXc+-dDZi7d4hM4rzwDmEJJbdurg@mail.gmail.com>
Subject: [BUG] dm-raid/raid1: IRQ stack overflow in bio completion during
 fstrim on NVMe
To: dm-devel@lists.linux.dev
Cc: linux-raid@vger.kernel.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is a plain-text resend. The earlier message was rejected by the
lists because it contained an HTML part.

Ubuntu Launchpad bug:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2179436

Running fstrim on an XFS filesystem located on an LVM RAID1 logical
volume backed by two NVMe SSDs can overflow the x86_64 IRQ stack and
panic the kernel.

I reproduced this on Ubuntu 6.17.0-14-generic and 7.0.0-44-generic
kernels. The kernels were not tainted. Ubuntu's default weekly
fstrim.timer was sufficient to trigger the original panics; no special
application workload was required.

Reducing the dm-raid device's discard_max_bytes avoids the panic in
repeated tests and appears to bound the problematic bio-completion
chain. This is a workaround, not a fix.

Only Ubuntu distribution kernels have been tested so far. I have not
yet reproduced this on an unmodified upstream/mainline kernel.

Affected versions
=================

- 6.17.0-14-generic (#14~24.04.1-Ubuntu)
- 7.0.0-44-generic (#44-Ubuntu), Ubuntu 26.04 LTS

Hardware and storage topology
=============================

- Dell PowerEdge R640
- Two Samsung MZPLJ12THALA NVMe SSDs
- No hardware RAID controller in this storage path

The filesystem stack is:

    XFS on /export
      -> LVM RAID1 logical volume (dm-raid, raid1)
        -> dm-linear rimage/rmeta mappings
          -> partitions on the two NVMe SSDs

The RAID1 members are in sync. No MCE/EDAC errors or NVMe media errors
were observed. The same failure occurred on multiple CPUs and across
several boots.

Reproduction
============

WARNING: These steps can panic the machine. Use them only on a test
system or during a maintenance window, with a working console and
crash-dump/recovery mechanism.

With the default dm-raid queue limit:

    discard_max_bytes = 2199023255040 bytes (approximately 2 TiB)

running:

    fstrim -v /export

was enough to trigger the panic in multiple independent tests. The
default weekly fstrim.timer also triggered it.

The failure is more reproducible with a value just below 4 GiB:

    echo 4294963200 > /sys/block/dm-X/queue/discard_max_bytes
    fstrim -v /export

Replace dm-X with the top-level dm-raid device. This setting caused
the panic within seconds in two separate tests.

Actual result
=============

The kernel reports an IRQ stack guard-page hit, followed by an oops and:

    Kernel panic - not syncing: Fatal exception in interrupt

The following is an abridged trace from 7.0.0-44-generic. Register
dumps, kernel addresses, and dozens of repeated callback groups have
been omitted.

    BUG: IRQ stack guard page was hit ...
    Oops: stack guard page: 0000 [#1] SMP PTI
    CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.0.0-44-generic #44-Ubuntu
    Hardware name: Dell Inc. PowerEdge R640
    RIP: 0010:bdev_end_io_acct+0x6e/0x280
    Call Trace:
     <IRQ>
     dm_io_acct+0x70/0x160
     __dm_io_complete+0x1b3/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     __dm_io_complete+0x168/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     [the preceding callback group repeats dozens of times]
     md_end_clone_io+0x4f/0x140
     bio_endio+0x15e/0x210
     raid_end_bio_io+0x49/0x170 [raid1]
     r1_bio_write_done.part.0+0x3e/0x50 [raid1]
     raid1_end_write_request+0x122/0x3f0 [raid1]
     bio_endio+0x15e/0x210
     __dm_io_complete+0x168/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     blk_mq_end_request_batch+0x142/0x680
     nvme_pci_complete_batch+0x57/0x70 [nvme]
     nvme_irq+0x87/0xa0 [nvme]
     __handle_irq_event_percpu+0x59/0x230
     handle_irq_event+0x36/0x90
     handle_edge_irq+0xd3/0x1a0
     __common_interrupt+0x50/0x160
     common_interrupt+0x51/0xe0
     ...
    Kernel panic - not syncing: Fatal exception in interrupt

On 6.17.0-14-generic, the same IRQ stack guard-page failure occurred
with RIP in __slab_free and with __dm_io_complete, dm_io_dec_pending,
and clone_endio in the IRQ portion of the trace.

Expected result
===============

A legal discard size or queue limit must not overflow the IRQ stack.
Deep bio completion chains should be flattened, deferred, or otherwise
bounded rather than recursively consuming the interrupt stack.

discard_max_bytes experiments
=============================

Each "pass" below means one complete fstrim invocation over the same
XFS filesystem. A crash is probabilistic near the boundary, so a
single pass is not considered proof of safety.

- 16777216 bytes (16 MiB): 1 pass
- 134217728 bytes (128 MiB): 1 pass
- 536870912 bytes (512 MiB): 4 passes
- 1073741824 bytes (1 GiB): 6 passes
- 1342177280 bytes (1.25 GiB): 3 passes
- 1610612736 bytes (1.5 GiB): 3 passes
- 1879048192 bytes (1.75 GiB): 3 passes
- 2147483648 bytes (2 GiB): 1 pass and 1 panic
- 4294963200 bytes (4 GiB minus 4 KiB): 2 panics
- Default, approximately 2 TiB: multiple panics on both affected kernel series

At 16 MiB, bpftrace tracing of bio_split during one fstrim run counted
587762 discard-related splits, with most split sizes at the configured
16 MiB limit. During that test, upper-layer discard bios up to
approximately 4 GiB were still observed being split.

This suggests that the limit changes where bios are split and appears
to bound the problematic completion chain. It is not simply reducing
the duration of one hardware interrupt.

Workaround
==========

Setting the top-level dm-raid device's discard_max_bytes to 1 GiB has
survived six complete fstrim runs:

    echo 1073741824 > /sys/block/dm-X/queue/discard_max_bytes

I also installed a device-specific udev rule so the value is restored
after reboot or device reactivation. The weekly fstrim timer remains
enabled.

This is only an empirical workaround. In particular, 1.75 GiB passed
three tests while 2 GiB later crashed on a repeat test, so the exact
boundary is timing-dependent.

Additional observations
=======================

- Full kernel logs and vmcores were captured with pstore/ERST and kdump.
- The failure occurs in interrupt context while completing NVMe
requests, not in the fstrim process's own stack.
- The trace shows repeated synchronous parent/child bio completion
callbacks through DM core and md RAID1.
- No storage-media or machine-check errors were found.

Possibly related historical fix
================================

Commit c8156fc77d07 ("dm raid: fix updating of max_discard_sectors
limit", 2019) described nested clone_endio callbacks and stack
corruption for an older dm-raid queue-limit bug. I do not know whether
the current failure has the same root cause, but its failure mode is
similar enough to mention.

Data available for maintainers
==============================

Sanitized log excerpts are included above. Full raw logs and
compressed vmcores are retained locally. Because raw logs and
especially vmcores can contain site or application data, they are not
attached publicly; selected evidence can be shared privately with a
trusted maintainer if required.

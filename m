Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797824303;
	b=GjCZ45qI3MY93pCZQxKkaoZx8ximFagzmZbqFZUgC/7livnA57XN1lGuCSxJKaKy9zP8
	 yEeKYCoVc8IRcQYjyPkSJL1Mhi+I1WBSJiJeLBD198R8KP88IxDbnGByRJer7eNiJ5Puv
	 fr0qyzUeZwwkvxV7VQpMN3ykbbTW6YY8qFaAv4k3uU682I2xW1KpNoaLJyDBMRvJ+VmH/
	 ISwnWrmu5jKHIRza4mPDfwfz+x5napjQO6fTZb9AeoDKHcw+qJKxcrGjvZlA9U63M2YT5
	 YifIVE9SKySfra01YjAUqYLG0QNnKAF5u/fB6mr8w4O9/JwIfCUasKFZLjlF4vNd7lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
	b=2UK7YUrfeO3qfDJvWPRc3rfR6pyw0Q/kK68hcE6X3LEO43cKnjWogL4Dkp+7+VFvFlyc
	 4bbSgLMmx8AtHfOlds/dJ+vO5T6DLWvOwVS6tKqM6va7ayjSRdbkrJRal4hgZ9Nvk4z5q
	 0d9xpb+UCqUtFFK9qxriIIlF7GJaKxQ2ehvuMTra9f846J6mm7B5jghuqzY6LoVd/ebuZ
	 8oDpgZ1eCjAMXx+ZvXiDIAyA8l5yC/VQYU++BF2RTm4wDR4gha7Rdr8FC8Ua8H1HmP7vA
	 qx2PtmyELfUiD6T9o1hTskSC/GD3XwAnjyZYZlB0IB4ClHISapFmoUry7W/WLAuSPOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nNVVGM3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C39606A691
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 03:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C39606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nNVVGM3k
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso677883466b.1
        for <dm-devel@lists.linux.dev>; Sun, 20 Dec 2026 19:38:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797824301; cv=none;
        d=google.com; s=arc-20260327;
        b=OqIZ2PzKnr0TjiOd3a3Tc/VU/JNeejojK8fhZKJDGREDlurKZa3POqGUTEafnQ7m5l
         7kBENofxN01NDoXu/Ymd7xcmSgYURktdCdPOqW9OiksUUYSk6ij0tNfKh8dIj5wgds64
         IZEj1LQQkdvslU0Kgfzaijg+nNFpNxGzyXh6Qzg4F7vJxHabveLjL943FD08erMgmybM
         9V6xiQ2bOGuQ0NEYTzbSLVClXKY1trqEujDugGh0oUmf8hBVwFhRVSPTV7bPIMUKc6Uj
         iYpREQl5mi/UNMF8MhxHazzd0qP0nPCdUfsf0mFVFcUpwOcX2ZwLazqo+hfy9FHbrPig
         YUuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
        fh=pDTrT2KG46+zrR+ISJI0LQG+S+hKUwkWfHXKXh3El9k=;
        b=Ko5GpU/zQl8H4ba4vjAy8ojqtzgyHZgDKjF8YmQf4WmH+6mzoGvw7Q0aVMPbHl8Pn6
         qp0bbbt8pxZfRs3W+ixja1rIG4TLlbj8b0Ap2qMC4ufw9nWnkEDUdeNpTqbN1yyhS6u2
         oCZ+mvSdyf6Aj1z4GKotrVEYaUZl/OdjsTEMl0zj4vkdovI1f/yDmo6d4xqIemh06EGU
         gtzm9qVLzJ+mK1qwjRwh53TugyDiGBtdZAZ9sz89BkQPMEiTrqFPbZzlkjM3HST3Q4MF
         eV/Yg+PtFR2vaNRLsI0j3WKRKjInlvxh1fQVsLX7i9KXgALYswlCwLBsiKnLODgRTPg5
         Zc2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797824301; x=1798429101; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
        b=nNVVGM3kSz7JdYRS3iQsa6g9tS0o7x62aQWhLiZCd2qyUFhwalowjH29sVqVWNkZut
         rAnHpXKzJ+s7kBgbrw6kjxMkFhrODCcj78FQMiebSqdsLjR25Z+X1II/+X+jGbfWzR0e
         sF3Y4EaSUyJBLfGiAksdeVj6pl2830gSaN/Y0f2xLnNaN9iBbYra26StwdSnrJzOWIsz
         /j+2wNoN/ukbRh0BKDKPTA3EURYK+PEZk8qjdD3t7dTAmdjY+OQLbG21jfNzyrLlWCUP
         teLL3uTy22MsgjnV5SIfSEdj5s7bzT0itZzx+BOuVojPIArqi8CIxClWUoBj2v/Fihmr
         70lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824301; x=1798429101;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O98aPLIM+cI2TFNCk3aALWUuVzqoFGHGr1Cv2z0Ho5o=;
        b=GNL4rSuswaN/cG5iOc4s09h5/qg1xc3dJ5d9B/uXnFJgXXBnw5LFJvFVQYiTfd/ilv
         upmZwdmUSUbYyQRD//EuU0HmZEXPWkvpm5UPadPrqTXOtCnIKXr75RSO1uZSs4wHQ6C1
         8hlN1ovwPc/A0EG+GObiPgc+GWstIoy174W8RpXOLkxhlUY0ubrDeRDmNmllxn4vSCx0
         V2l6mdjfO9eJDjU4YXPumEn9o6HBWrYggSdeRRZ/DKkkF8CJ/I4rb5xmo/2/ctL9TF8M
         4eTIoJU1OyIibuhUxO4yK1PEGURSrX74+xgB29p6O4PBF/Eh7ieFxPa6mdP8W7WISu1O
         /Frw==
X-Forwarded-Encrypted: i=1; AL+hErFt92n4t8fJoMtUBoZ2xEHlaAN3tb3lGR5l6mebLdEHzUXrhsNpVNfYSBb44Wru8hNhjO1pxcP3Ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYif65GBHz2iKUNP3q0U1zFD4I3UJ++XrsrRV5bYkymBSRtlqE
	a00hPVjvwW+g+/8Iz7tGrvfFYRq2ZuDv/+0Prjlu/KeEmTiy0cHTZ4fxwctMshD61rHTZll4yjM
	20BcCi3xUQMpX0ZVpOBXAKH/sTAVonDUzm9tjgcXp
X-Gm-Gg: AZFdTZf/C2rhOlaaqo2WhKNIcRl5bMo9GpHXOGg4fiH2n35mRZxkyvmDqoyUMrogR5z
	4aqUmycYnU0GSRnANjM0liPgL8F0D6q9d0oYJPaYZraD1IvwscooQ9yL9j7vFLyaOIiBOucs1xY
	1ZpWsBB1l0T0gWmm/cCtHpwHpyRgYQyOGweAZgQrbi6eaqbwXlVfsn4Nnj4xm8eRsWWAMNK94KC
	BaMj6avC9tsZZNIht7O30K8cGAWpoQUOA+ygKT2uXq5fOapXwtKJSdUkfDPorJxDy1pNjKotzLp
	Y4knQW0LVtKYjjvGBcfDO/R0WIY5bgTQxFNlYh5BRolDKgFxNIxm27dT6FtHgmdu19uaDJ959Ys
	MacolHox6hgSAeTYLLnhPEJe0y3LajqBvZF/qGc3iCxK2+Wy5T1QNpZQ31v3RxXfT7P3Upt+Uae
	1pBE7yf19dsaxzZMZ+txVMHeLdSHVj4gwybINzguDEyGFNfOLha0cI0f/VmCDQv7ZWfG8lh4nMr
	e0WbqvjJhmXQkuMB5nt3UBluQFCXN9kc3D00S9QqEBzN7nGkgCyKba525g=
X-Received: by 2002:a17:907:2d27:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c599c543772mr363195266b.15.1797824300392; Sun, 20 Dec 2026
 19:38:20 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261116223301.1706170-1-sarthakkukreti@google.com> <20261216201143.GF2008@quark>
In-Reply-To: <20261216201143.GF2008@quark>
From: Sarthak Kukreti <sarthakkukreti@google.com>
Date: Sun, 20 Dec 2026 19:38:08 -0800
X-Gm-Features: Aa3M54o920VViUJISZjvw_Rjudi9g7mO7HyJGAufWRqors8yEPhJUp1mO6aVUyw
Message-ID: <CADR0QSKk7zwpDhe9XoWPQyYivBmh8Diofgj8_d0DD4Z+sUu37Q@mail.gmail.com>
Subject: Re: [PATCH] dm-verity: export verify_wq to sysfs
To: Eric Biggers <ebiggers@kernel.org>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, 
	Brian Geffon <bgeffon@google.com>, David Stevens <stevensd@chromium.org>, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 12:11 PM Eric Biggers <ebiggers@kernel.org> wrote:
>
> On Mon, Nov 16, 2026 at 02:33:01PM -0800, Sarthak Kukreti wrote:
> > Under heavy concurrent read bursts, dm-verity workers blocking on
> > dm-bufio reads or locks can cause workqueue concurrency management to
> > spawn hundreds of per-CPU kverityd threads across the system.
> >
> > Export verify_wq to sysfs via WQ_SYSFS so userspace can inspect and
> > configure workqueue attributes (such as max_active) per dm-verity
> > device under /sys/bus/workqueue/devices/kverityd-<dev>-<id>/.
> >
> > Co-developed-by: Brian Geffon <bgeffon@google.com>
> > Signed-off-by: Brian Geffon <bgeffon@google.com>
> > Co-developed-by: David Stevens <stevensd@chromium.org>
> > Signed-off-by: David Stevens <stevensd@chromium.org>
> > Signed-off-by: Sarthak Kukreti <sarthakkukreti@google.com>
>
> How is this planned to be used?
>

The intent is to let ChromiumOS cap max_active on heavy-read devices
and evaluate tighter concurrency bounds across lower-end platforms.

On an 8-core system, we hit 400+ per-CPU highpri kworker threads
serving verify_wq during heavy concurrent read bursts after commit
c25da5b7baf1 ("dm verity: stop using WQ_UNBOUND for verify_wq")
switched max_active from num_online_cpus() to 0.

> I wish people would focus on having the kernel set good defaults.  These
> tunable knobs keep appearing, and they tend to be tied to implementation
> details that change later (try_verify_in_tasklet, use_bh_bytes, etc.).
> Also, many users of dm-verity do not touch the knobs and do not get the
> benefit.
>

That's fair. I had tested out several variants of this:
- Switching back to WQ_UNBOUND regressed tail latency for devices.
- Switching the default max_active back to num_online_cpus() was close
to the current default in our tests, with minor latency differences.

The current max_active is still a good default for most systems;
standard WQ_SYSFS just lets users fine-tune it on lower-end platforms
without adding a custom dm-verity knob, similar to dm-crypt.

- Sarthak

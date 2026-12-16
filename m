Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451276;
	b=hCMElFzBYhMP1m+IExDw9CHv1idxpz/SxRe8kIc+/n+oNm1rLOGEKhspwMDybkZSYmIl
	 5iTFOuRbFsez3xrq8LDfX76ay1bSjUV0fVSffcsTOf0PfPrgrzuJUKr9Y7h2HbcncwrLX
	 gqya+EPGq8lKj77Lr85H868XgqEaAwamp83Kh/S6+uNX1F0XIA2kkKOFX/VN/TUVKoF+q
	 e/iupgulMuBf+ZBXRZoriH/85RQ/EOZewETtK9bR4ew9L2mQzSRKhUErOiD9faIf0FUZ6
	 7D062L78JVys2JNPEkHUJd8KqZ3VOeyonIBSjpWR7C7f0cGEhvuHnqk2V4YvfcdlQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QDY27jGo5PmwtspXNtCH7po8KCuWRWvWLZQlyPholwI=;
	b=GkooEn9oR2mYOB1uYGtaFPkfvW2ni0IC01wyHnU0MQeRPQ+rbpsfvaRuRj371Z6+2i8/
	 P5pqRabzgruWbRC8bFpDVAb5D0iCotqzJ+xOxwYzgvFKNBc6EzlFGIO1Df66/vdkGkCsf
	 hixdvVWFUBXdLM1ynBZfP92GnQYWHZf/9HfOuGBC9RiJJPcDwKDXwm4APqlaxxAKY7fLX
	 Egz1nNpxveswoZnVsMWnOfO0grEDUsNjMqow4gsoevnGo1XDEvLyO6h7Mzu3eZ39mS+3b
	 DXU0gBWatWtWGC7GhJJ0ciX8KfGZHcm4CK8yz0aGWCWySFIOQgvDhrY/H8lN0amt1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFVHuBmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D72606A31D;
	Wed, 16 Dec 2026 20:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFVHuBmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A564B1F00936;
	Wed, 16 Dec 2026 20:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451276;
	bh=QDY27jGo5PmwtspXNtCH7po8KCuWRWvWLZQlyPholwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JFVHuBmOscbIRLvM3W/tkrEu/rXLhzD70kOYc+e2Qvti/NaN3rLNmearuz7Z5ohBr
	 NdIfpgXT4qntmwb5KogBxHctccF88EI11wt+pHh3Q5BQbqmt4BJA7C/2OJUW1WafKf
	 MiWjQX5NEBO7lu3xQvDrCqbujiG6isJezy7HXgoT2Qsnh1TUdOdZEaYFM0JGR1ZATY
	 1B+/sJ9DKo37jpcGct5q/H1c4KjmSuclUylff2+3K+8DDN2GVbnMJbXD51dEWgIOal
	 3HLCMxBdzUsbmjtPRQTcd7OFmvPEM0GXuBVfsY7+yHQV444cqJuuWQMUJVNi1TtBCc
	 roKdeA8k1l2rA==
Date: Wed, 16 Dec 2026 12:01:13 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org,
	mpatocka@redhat.com, bmarzins@redhat.com, sarthakkukreti@google.com,
	bgeffon@google.com, stevensd@chromium.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH] dm-verity: document the per-device verification workqueue
Message-ID: <20261216200113.GE2008@quark>
References: <2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn>

On Wed, Dec 16, 2026 at 06:27:55PM +0800, shao.mingyin@zte.com.cn wrote:
> +Workqueue tuning
> +================
> +
> +dm-verity verifies hash blocks in a dedicated workqueue named
> +``kverityd-<device>-<id>``, where ``<device>`` is the dm device name (for
> +example ``dm-0``) and ``<id>`` is a system-wide ID allocated at target
> +creation that distinguishes multiple dm-verity targets.  The workqueue is
> +created with ``WQ_SYSFS``, so when ``CONFIG_SYSFS`` is enabled the standard
> +workqueue attributes are available under ``/sys/bus/workqueue/devices/``::
> +
> +  # echo 64 > /sys/bus/workqueue/devices/kverityd-dm-0-1/max_active
> +  # cat /sys/bus/workqueue/devices/kverityd-dm-0-1/max_active
> +  64
> +
> +``max_active`` bounds the number of in-flight verification work items per
> +CPU.  Under heavy concurrent read bursts, verification workers blocked on
> +dm-bufio reads or locks can otherwise make the workqueue spawn many worker
> +threads.  Lowering ``max_active`` limits that concurrency at the cost of
> +less parallelism; raising it allows more outstanding verifications.
> +
> +The attributes are the standard workqueue ones; see
> +Documentation/core-api/workqueue.rst for their semantics.

Will this UAPI committment to specific implementation details prevent
dm-verity's implementation from being optimized later?

In fact this new documentation is already misleading, since with
try_verify_in_tasklet (now the default on Android) small requests are
verified inline or in softirq context, not in the documented workqueue.

This documentation also conflates the concept of workqueues with the
kworker / task execution context.  dm-verity also uses system_bh_wq.

Also, this documentation misleadingly claims that "hash blocks" are
being verified, when it's actually data blocks.

- Eric

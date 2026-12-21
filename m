Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878646;
	b=yQR8AIDl7ScftjpRHDQVLQUdglSDKLRcJlzrfEdrNet3DqBnJhII5go6HaPfV8DD+Nmn
	 JPX3RrvEaGX8qmYUwqE9s7jR1keUKskfdQeh82235iBLNkVti4TpLmFmkHi5kE87LWdCB
	 vnDwX0UZbw4OInyCfTFyPmtqrPMeeZtZ99PHgvVF1qaZNIPk4OgWHb6sjogkfPOFCWHVx
	 siZMujPCT1A92c9VGE03PedmsEL7aVJ2c4DV/uG/Sl0X5LDeB+QQWYdQhXMP55BAVZ82O
	 +XknuHGsbHEDYvUZt2gRBft3/o1LpJyOt2A+2eNOrKjtbgZ7cSOoAP9sQGpnfHCfSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=khC3gluJ2Y+DPSM7bt68KBxYPlmBkCpRF/WmpXXIjAo=;
	b=xUg0tqktqeLfu7GmTD0fDOwpbivWKXwvmbA4afslhcW2F3gDNtQ+QVQ3/aAfgIAo1+tg
	 FkumBSB513uyomRrK3yjhiBMkCWXTdoRLIeL7VqUPBzfd2cT6foZwsN9TVkBhyNwXHH8F
	 Lz8kxVmJLwgZ0U5rdRwr5zwHTEzDjNH9W6eV6nPtgMSm4fsUUrcbpoI4a/Gvi1ck/W5lJ
	 hf4qS+EX4wYVX55lQv03NyM+ZfGO9p6rbFr0lpU3y7L+jZraGNLEhjXWxia3Av7Gd8Lw+
	 j4FXBLGAXrheFwuFArnwKpNHPnbQESlnMfnxUcH2xuZoE+nq4AhKf4nF31tzjVTaRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGFOXHbz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEE56073B43;
	Mon, 21 Dec 2026 18:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGFOXHbz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4F31F000DA;
	Mon, 21 Dec 2026 18:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878646;
	bh=khC3gluJ2Y+DPSM7bt68KBxYPlmBkCpRF/WmpXXIjAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BGFOXHbz5yaq66tlG8TFfP1LPilbWrCaYgUEKeAzu6FslRjuGWHUYvGnDcKjv7OOy
	 4f5FaKgmjWwi8jNtAaPAm4CadzECahsZoaiIHfpRzryDvvtwDCowh+v9F8sGnJ/tag
	 18oAJ/dbifDMAYGLqJNq1C2JKbV5vKU+o/B6meTp0i1y8q44mNNjyRz63R1G8E3isQ
	 x+Bjm/AXgpOrudB6MY4Ksqn9ZVtnwbQfO8Hv01ZoOQHtB5g50li4BcVJnQjDycSmCl
	 YLWV72BcT/1yhCO6BvS5E6zLnJLFbY3y0TZHUjFhR5tgypJubFKuVD0vRwAZz/VUXl
	 rlV8ba+wbHLYA==
Date: Mon, 21 Dec 2026 18:44:04 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Sarthak Kukreti <sarthakkukreti@google.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Brian Geffon <bgeffon@google.com>,
	David Stevens <stevensd@chromium.org>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-verity: export verify_wq to sysfs
Message-ID: <20261221184404.GA16085@google.com>
References: <20261116223301.1706170-1-sarthakkukreti@google.com>
 <20261216201143.GF2008@quark>
 <CADR0QSKk7zwpDhe9XoWPQyYivBmh8Diofgj8_d0DD4Z+sUu37Q@mail.gmail.com>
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
In-Reply-To: <CADR0QSKk7zwpDhe9XoWPQyYivBmh8Diofgj8_d0DD4Z+sUu37Q@mail.gmail.com>

On Sun, Dec 20, 2026 at 07:38:08PM -0800, Sarthak Kukreti wrote:
> On Wed, Dec 16, 2026 at 12:11 PM Eric Biggers <ebiggers@kernel.org> wrote:
> >
> > On Mon, Nov 16, 2026 at 02:33:01PM -0800, Sarthak Kukreti wrote:
> > > Under heavy concurrent read bursts, dm-verity workers blocking on
> > > dm-bufio reads or locks can cause workqueue concurrency management to
> > > spawn hundreds of per-CPU kverityd threads across the system.
> > >
> > > Export verify_wq to sysfs via WQ_SYSFS so userspace can inspect and
> > > configure workqueue attributes (such as max_active) per dm-verity
> > > device under /sys/bus/workqueue/devices/kverityd-<dev>-<id>/.
> > >
> > > Co-developed-by: Brian Geffon <bgeffon@google.com>
> > > Signed-off-by: Brian Geffon <bgeffon@google.com>
> > > Co-developed-by: David Stevens <stevensd@chromium.org>
> > > Signed-off-by: David Stevens <stevensd@chromium.org>
> > > Signed-off-by: Sarthak Kukreti <sarthakkukreti@google.com>
> >
> > How is this planned to be used?
> >
> 
> The intent is to let ChromiumOS cap max_active on heavy-read devices
> and evaluate tighter concurrency bounds across lower-end platforms.
> 
> On an 8-core system, we hit 400+ per-CPU highpri kworker threads
> serving verify_wq during heavy concurrent read bursts after commit
> c25da5b7baf1 ("dm verity: stop using WQ_UNBOUND for verify_wq")
> switched max_active from num_online_cpus() to 0.
> 
> > I wish people would focus on having the kernel set good defaults.  These
> > tunable knobs keep appearing, and they tend to be tied to implementation
> > details that change later (try_verify_in_tasklet, use_bh_bytes, etc.).
> > Also, many users of dm-verity do not touch the knobs and do not get the
> > benefit.
> >
> 
> That's fair. I had tested out several variants of this:
> - Switching back to WQ_UNBOUND regressed tail latency for devices.
> - Switching the default max_active back to num_online_cpus() was close
> to the current default in our tests, with minor latency differences.
> 
> The current max_active is still a good default for most systems;
> standard WQ_SYSFS just lets users fine-tune it on lower-end platforms
> without adding a custom dm-verity knob, similar to dm-crypt.

Was try_verify_in_tasklet enabled during these tests?  It should be
enabled, as it greatly reduces overhead for small reads.

There's also the pending optimization
https://lore.kernel.org/dm-devel/20261207052524.8555-1-ebiggers@kernel.org/

Together they greatly reduce the number of work items that are
scheduled.

Also, did you notice the work piling up on one CPU?  Configuring the
disk's queue to use rq_affinity=2 can help with that.

I'm just wondering if tuning max_active is targeting the wrong thing.

- Eric

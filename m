Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451907;
	b=2StehipavpaYzdNmr5KyXKnNqDpxWU/lsTdEokQ8PF5ciceP3lA8ue6s+iOhDO521PEb
	 HdgxWt/llXQ4yEYrMv+nE2oSNHevwHnVKlaU4qLJ37BlXnI5vIO2p+t5HrCqAh99mObt2
	 zTMCnoqkELwmfJFnoaKjg6ObkOVUPOw0w51FYhrCrUBkHQM7g5wl3FoPWaX5bGyKJ8RJJ
	 xYLlAcOhgT+gV+MxyON+a7HiLc+nTrwBehISwH3pzouVkA3soz5vtwl/4wSHCozvbY+2E
	 HZJSK77boE0VoeHWpy1YJKtC4YQEb07316FwzVKkZZlpdbYnw9xX/zXa514tZ/25l6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YjTmn4WGTsGTfYF3UzxZMp51C8fui7kFYjeCuhgnbuw=;
	b=SrfhlKysh2A7iAn7aB1qLSvmyF+Qzhq/k7N3ICTG8wRXbT0pZRb9JGXGNhl9mya4ttP0
	 zQX45fJVcbTGUmE6bA4hogJuhpzpbYGeMH6lEadRbKD2OIATwmIV4NXdCOo6H/MMSh/wR
	 3VpkEOu90Gee23i+eb6ot/l43LoVYgzIqqAVx9/NsvIySUTYj23b8m290qqSGS7f5QRAZ
	 arAZkhhQnBAevL54AFzi6dFwJW195ulnQnBnbD/Y2mhKvIqLGTiyQSQZfDmOosmNXqmHM
	 FcVM+zeEUups/Egb+dVeXFUYRX4YCtwY1qFPGE2/2xy9iaqQEvOGMSfgUKC+LgQxpOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtwLfC4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BCB606A69E;
	Wed, 16 Dec 2026 20:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtwLfC4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72151F00936;
	Wed, 16 Dec 2026 20:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451906;
	bh=YjTmn4WGTsGTfYF3UzxZMp51C8fui7kFYjeCuhgnbuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PtwLfC4Kijpo6L5Qd9oBWQE24SnDZE8mdgxSmaVu7MCPAYDe9hmL3DLHdDOoGOmVv
	 BTjlWR0bPYnF5q8MA1twAzmAhxUtGDgct9ZIWAQ4xe8D6sttEnhRvQhAJCL0gY5Awn
	 Y4D7aB8sPdxWgIGFvYMszyW9GtbeQuBjN2wSAw9INUn5lHBqdQWVguKWVrAX2dMhAO
	 FHPZFUYv8qmhvQqcJef71tLIH8FJxLRJlOuNJQg9jXda1pJgID4Pu0PzPq8XIFfMj5
	 d65NmIxBxKbTpCocrWQIEfZKqFYX1kUZ5mK9kXAx/d7fR5lFYQ6YxQ42I+UX30laFp
	 rxdg7kJ2C+NvA==
Date: Wed, 16 Dec 2026 12:11:43 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Sarthak Kukreti <sarthakkukreti@google.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Brian Geffon <bgeffon@google.com>,
	David Stevens <stevensd@chromium.org>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-verity: export verify_wq to sysfs
Message-ID: <20261216201143.GF2008@quark>
References: <20261116223301.1706170-1-sarthakkukreti@google.com>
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
In-Reply-To: <20261116223301.1706170-1-sarthakkukreti@google.com>

On Mon, Nov 16, 2026 at 02:33:01PM -0800, Sarthak Kukreti wrote:
> Under heavy concurrent read bursts, dm-verity workers blocking on
> dm-bufio reads or locks can cause workqueue concurrency management to
> spawn hundreds of per-CPU kverityd threads across the system.
> 
> Export verify_wq to sysfs via WQ_SYSFS so userspace can inspect and
> configure workqueue attributes (such as max_active) per dm-verity
> device under /sys/bus/workqueue/devices/kverityd-<dev>-<id>/.
> 
> Co-developed-by: Brian Geffon <bgeffon@google.com>
> Signed-off-by: Brian Geffon <bgeffon@google.com>
> Co-developed-by: David Stevens <stevensd@chromium.org>
> Signed-off-by: David Stevens <stevensd@chromium.org>
> Signed-off-by: Sarthak Kukreti <sarthakkukreti@google.com>

How is this planned to be used?

I wish people would focus on having the kernel set good defaults.  These
tunable knobs keep appearing, and they tend to be tied to implementation
details that change later (try_verify_in_tasklet, use_bh_bytes, etc.).
Also, many users of dm-verity do not touch the knobs and do not get the
benefit.

- Eric

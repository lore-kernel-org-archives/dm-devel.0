Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992368;
	b=t3NzhdYZO0p0bZilRp1Yu/r6vElkxl2nvc6R48dU+kf7054grCZvPlXMqS+2SyQWOdmx
	 rzaVmFb+PmlFlKSNc7NGZQxZ/Bcr8bWmhMKlaHV5suL48jDEXqHjxUuVkfayI4fcWe6gL
	 i7r5m0ZgCRoNO6ARACAqE4ejxhktsgm2sGDwmeu5rc9LqVG2rFOQYVO5YzA3GJhv+eH0F
	 PF9rrYLTwzz7dPGlI6NqXwd0kDdclBYFO1tdJeap0spHrzxU57cwfhZkUMkyHOUt3o9kL
	 RBY6D7TQ0KGz/GwIdhHcRR1cPQ0aWp3WZfdujx5d6+DuaEWY4mucz1vi8Po0fxLeaHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992368;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c+iM767iVfS5t7Vkc4EOR5dr/2d1PxUvQ1drvE590xg=;
	b=XrJKJ5Ae36PtqpsqrqfQXinwHZvCSNT60XUsTb6p3frMOiiuOJHgmDdSQhlNStijZrW9
	 5Q8aX6O2HTHuUwU6w1ac3hUNCqb3Z9EvPEb8TtOdKdeAfB2AVhotP4Kv0TmSOoBI92D/d
	 PLqt3cYkLHMjU0CS+bTHaOKu89exzwJ6llGN6LW5VVMzInUlpY5+Lq53K9oUheCg0KoMS
	 X2MZbN5ok0jVfmQlqWbe2D6ugrhyYoLUhV7WUgqZKDxE8SHLEqPsIPyPGYI0oIUhDbIYk
	 bwpcFqRRcXNe0/W0RYQQVd67QVRNrSQDsJ4xs6ZZbTqkBnyOs25AqYX8ryRVFJJejeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXn5pHbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E90606A325;
	Sun, 29 Nov 2026 22:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXn5pHbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149C61F00897;
	Sun, 29 Nov 2026 22:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795992368;
	bh=c+iM767iVfS5t7Vkc4EOR5dr/2d1PxUvQ1drvE590xg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PXn5pHbj+49nK/TA1yGoRCyJzFkajnwe7Q6kiSRYJccUd0oYn36UjVfvvLRgYrBNA
	 zubS6FJhXc5Aef6kRVbac2Q7QCsJMu1MSg60XdFIgtdjRLa3P2mtAl7bJEmCkXi+Qa
	 nQp1Oej4tIBgws/sDaShCGo0fJDvm7DLnz0oxlBt2jNIT3MliquNv0LsfEx6bCGn0p
	 O0zW5l/qIKQaYAmFVBJKouNuw8DBFt1xmm1ASBA0HUhT1IQqu/ZV+6rGIdPL2/AhWh
	 2Ez96q9pcuHgyCt+AhaH/EXbhidAKhvJ1okI1IzbeqZ8A9HI0ZXtbY0VHGQ8+8fSV3
	 KJ3hYrs+OcSbQ==
Date: Sun, 29 Nov 2026 14:46:06 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: dickson.wu@certik.com
Cc: stable@vger.kernel.org, Mikulas Patocka <mpatocka@redhat.com>,
	dm-devel@lists.linux.dev
Subject: Re: [PATCH 6.1.y] dm-verity-fec: fix reading parity bytes split
 across blocks (take 3)
Message-ID: <20261129224606.GB2118@sol>
References: <2026051205-secular-hazing-d19e@gregkh>
 <20261129-dmverity-fec-61-v1-1-89985e68573a@certik.com>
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
In-Reply-To: <20261129-dmverity-fec-61-v1-1-89985e68573a@certik.com>

On Sun, Nov 29, 2026 at 05:29:23AM +0000, Dickson Wu via B4 Relay wrote:
> From: Eric Biggers <ebiggers@kernel.org>
> 
> commit 430a05cb926f6bdf53e81460a2c3a553257f3f61 upstream.
> 
> fec_decode_bufs() assumes that the parity bytes of the first RS codeword
> it decodes are never split across parity blocks.
> 
> This assumption is false.  Consider v->fec->block_size == 4096 &&
> v->fec->roots == 17 && fio->nbufs == 1, for example.  In that case, each
> call to fec_decode_bufs() consumes v->fec->roots * (fio->nbufs <<
> DM_VERITY_FEC_BUF_RS_BITS) = 272 parity bytes.
> 
> Considering that the parity data for each message block starts on a
> block boundary, the byte alignment in the parity data will iterate
> through 272*i mod 4096 until the 3 parity blocks have been consumed.  On
> the 16th call (i=15), the alignment will be 4080 bytes into the first
> block.  Only 16 bytes remain in that block, but 17 parity bytes will be
> needed.  The code reads out-of-bounds from the parity block buffer.
> 
> Fortunately this doesn't normally happen, since it can occur only for
> certain non-default values of fec_roots *and* when the maximum number of
> buffers couldn't be allocated due to low memory.  For example with
> block_size=4096 only the following cases are affected:
> 
>     fec_roots=17: nbufs in [1, 3, 5, 15]
>     fec_roots=19: nbufs in [1, 229]
>     fec_roots=21: nbufs in [1, 3, 5, 13, 15, 39, 65, 195]
>     fec_roots=23: nbufs in [1, 89]
> 
> Regardless, fix it by refactoring how the parity blocks are read.
> 
> Fixes: 6df90c02bae4 ("dm-verity FEC: Fix RS FEC repair for roots unaligned to block size (take 2)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
> [ adapted to 6.1.y: use dm_bufio_read and the u8 parity buffer ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---
> 6.1 has no dm_bufio_read_with_ioprio() and keeps parity in a u8 buffer,
> so this uses dm_bufio_read() and memcpy, the same as the 6.6.y backport
> 03348b440f69.
> 
> Tested on v6.1.193: W=1 build of drivers/md/dm-verity-fec.o, base vs
> patched, no new warnings. In a KVM guest, an FEC-enabled verity mapping
> read and authenticated all 16 blocks on both kernels. The data was
> valid, so the parity recovery path itself was not exercised.
> 
> The backport and the test runs were prepared with AI coding tools
> (OpenAI Codex agents, with review by Claude). I went over the result
> before signing off.

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric

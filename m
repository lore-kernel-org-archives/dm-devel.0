Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548185;
	b=bEdiKzty1Yor0+OL0L/7Bm0YAC81G/lQ8VzDaF8px8QGoNRG96mAWx4sGgdNRDO65aSm
	 e/PJbmdBAquds02DtAIHXoJOZSswrCcZMurOlOxZXv0iW440Kww5x3ouv0kueHc3LMwiD
	 rHE/TJ7vOaRF5G98E1zWWr6VRaZsVGSx9T+0GqXD/WQJxh/cHc9sf+GHg6wFq4zRvQrj2
	 8Vzi1P3bcRtdeDVRAcIHFwFwKRWOZxhcmvxXWvxlC27I08mUIivf1e3SIDs05jkzGsSNd
	 wB1DufGhCGXtmGiBcEPygzYdbVgL+GKjamtKyAPr5IEQxVRpQzJwKsIdRyuOotxA6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ELmbV8L4kgSJQJT52/vSH3K04yfolKc2W07jbtBsX4A=;
	b=428iKPm3hlosIEy3Xuq7NUZfcjliqeap///xFZtccY7jsC2H5JHQ9UuPvo1hFQDz3NQl
	 tELxvYeXPNACt40nrPmydTp09c+swY8FXHTJiBCevpCqZyQyRcHsWcDfRWcduMHlACNFx
	 KjTPgLkmVZztNw2WL26gSvfvGI+8ql1/SC0uYTyR09UHVF49lyUC2UDWgSh9WenjzSTa5
	 B55hiAgoKEwijJaBln8bqr2Q1tYdWnJhkNl1sPDqNonuGukRuUfYiKzorZxUduxCt4aml
	 Gcd+KGdc0qzz3dnRvJY7JGLfiHoiGPIM5AMXds+qI8SjXmoJ36jBV6UnJF5cFa9/g/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MpYo0Ma/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF74606A689;
	Tue, 29 Dec 2026 12:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpYo0Ma/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62481F000DA;
	Tue, 29 Dec 2026 12:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548185;
	bh=ELmbV8L4kgSJQJT52/vSH3K04yfolKc2W07jbtBsX4A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MpYo0Ma/U7SKM8AU7ErzqYRPxcNIFW7Izs9Dtduv5kkOQqKL22iq7pMqKPY3p1j6x
	 9dESQuQ2NBQMFcKrY076CTtASvg5Q3GPgYVIrUjNrMFIhgMdxuaTjR3jpz/XX8Fquw
	 W8EU0glBgTJ6WLvc5AZ2VB5sNJcpzp2GQVVDYTN92PB+w04ZAI35+HV1AeTrreQNYg
	 jozZyHImx4aItMRtp6H35OLR9JmFJ1TxrisTDUKv0SnSevGnCvBlF0OK5DDs9Q/AnL
	 MjbtERNpjtAvur/JffKU0Kr0HXT78UKT8KV6ly+LQPk7/CzgqJev9JejcDeejGRyCz
	 HDchawpfTd56A==
Date: Tue, 29 Dec 2026 13:43:00 +0100
From: Christian Brauner <brauner@kernel.org>
To: luca.boccassi@gmail.com
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org, 
	dm-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] dm-verity: keep restricted keyrings across module reloads
Message-ID: <20261229-krallen-erarbeiten-wahrsagung-7cb6a79af597@brauner>
References: <20261228150513.1104721-1-luca.boccassi@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228150513.1104721-1-luca.boccassi@gmail.com>

On Mon, Dec 28, 2026 at 03:05:10PM +0000, luca.boccassi@gmail.com wrote:
> From: Luca Boccassi <luca.boccassi@gmail.com>
> 
> Unloading dm-verity revokes its keyring even after userspace has
> sealed it. Reloading with keyring_unsealed=1 then creates a new open
> keyring, losing the original keys and the restriction, which
> defeats the point of the one-way sealing.
> 
> Keep the owning reference in the built-in keys subsystem. Withdraw
> KEY_SPEC_DM_VERITY_KEYRING on unload, but keep a restricted ring, even
> an empty one, and publish the same ring on the next load.
> Make ensure that there cannot be a race between sealing the keyring and
> unloading the module (which revokes it).
> 
> Fixes: 033724b1c627 ("dm-verity: add dm-verity keyring")
> Cc: stable@vger.kernel.org # 7.4+
> Signed-off-by: Luca Boccassi <luca.boccassi@gmail.com>
> ---

Seems entirely reasonable to me.
One thing: we generally split selftests from semantic changes.
So could you please resend as two patches?

Thanks!
Christian

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323308;
	b=M3Dse2sQxNctZH178Wy7sBkG2cNDkcfQvla+/fqURv5vLfJSMZjIPX7G56jLP6QLTcJQ
	 2NdK91Dy57uWctA1zJl+wsahkeIltdTZSZlagqTNMWjudJc6npYAtOBcNrajqGdnKBC0L
	 QoCFRo2U3dqfuBbstYNtSsQ3DOdWh6H5SbDzqDJXeeca/iZXy39rFWG8q7EsCyiwBG4WO
	 shI/C24vAJA8kiNgap7WrRgXmKL8kBhDU1MBGD8PFlvEybdA956AZPzqRvDaT0bQEVLuB
	 ESJGUmS9+r6Cv8TQxtnUQC59IyWmD9bpvd7oczX4QxuVeucT7COi/GGhEcse9WDwoXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323308;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Jvv7/arG11NLUWql3sngXP3qXo4lIR2c9CW/As6vPSY=;
	b=exc6RB33d5gXHTCZraXYPrUh+tACOSvQKKHgPZRBwdKO9QCUE9Tf11qjGgvnFrQfy4+z
	 PwJ9/T0rcq4WHEgB04+N7FdSwU9F9Qd6n0x2Jv9a6PvnW70wQ40oPpwBW0tK54xmdwmse
	 zYFlU3k9+Wljry4WegX16frPQbtTEP+DfXfp3Yw+I226knz1Y5zLI+ZNAXsQwd+akVtSh
	 D7io4aByZ0PEt27sQQCN7kHdxQwWifzQvDNN+UdcdYM15peuB1blDbFC89QzRRo2qC35W
	 pIXis59/CVOSFCDzef22Yj7EEvsy61kw/3BH2YnZrdth3S0hlr11VYAsUa8iEtJg0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf7MQ6Vm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F13F606A322
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 18:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf7MQ6Vm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 969161F000C1;
	Thu,  3 Dec 2026 18:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323307;
	bh=Jvv7/arG11NLUWql3sngXP3qXo4lIR2c9CW/As6vPSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bf7MQ6VmmoeO/QhIce3Zw7MWeu88TxFZ4WpXvS2UK//Ka6A+lLBFFSvRvt0bjnU1L
	 H8oWxM3AJGjvMxs9mJHQk1QkjQhTmXKdlIgfitZMNAKu7cWr9bBLbx4qZQWaJdr7lM
	 OYln9uGCLrefs92u5PVjr8LDXfvPEgR0m1nTCryYL8+byz6RVxCkDMuKyH1hLNmboy
	 Wyl41fQANJAt56NUFqQtkKhpXkHy2M/PflegmJI7SPZONExyl3lGZ0/6+I77tK1tjI
	 4JoasReYlV4+sDNFWRHhJHBpSZ7OuNSZHbUG9/G4pKdI97yWnVD2zeM50sGDZINMd7
	 VUusjHuKNNGTQ==
Date: Thu, 3 Dec 2026 10:41:46 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: =?utf-8?B?5ZGo5Lyf5rGfIChXZWlqaWFuZyBaaG91KQ==?= <weijiang.zhou@unisoc.com>
Cc: Mikulas Patocka <mpatocka@redhat.com>,
	"dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"samitolvanen@google.com" <samitolvanen@google.com>,
	"agk@redhat.com" <agk@redhat.com>,
	"snitzer@kernel.org" <snitzer@kernel.org>,
	"bmarzins@redhat.com" <bmarzins@redhat.com>,
	=?utf-8?B?6YeR57qi5a6HIChIb25neXUgSmluKQ==?= <hongyu.jin@unisoc.com>,
	=?utf-8?B?5ZC056Wl56aEIChYaWFuZ2x1IFd1KQ==?= <Xianglu.Wu@unisoc.com>,
	=?utf-8?B?5ZC05ZGo6ZWcIChKdXN0aW4gV3Up?= <Justin.Wu@unisoc.com>,
	=?utf-8?B?6IC/5oWI54aZIChDaXhpIEdlbmcvMTAwMzkp?= <Cixi.Geng1@unisoc.com>
Subject: Re: [RFC PATCH v2 0/4] dm-verity: fix FEC turning I/O errors into
 corruption reports
Message-ID: <20261203184146.GC2267@sol>
References: <5188c1e8-c08a-2a56-7e4c-1d84aba4df35@redhat.com>
 <179436615557.34024.8414792860115638345@unisoc.com>
 <c610cc13-cffb-45eb-6750-40a814d60efd@redhat.com>
 <CABCJKucwN7yMAp_cgcyJaFJ=XjKPz-rZ5wc=nKe53Dk2dURVQg@mail.gmail.com>
 <20261113053639.GA76778@sol>
 <6b4ac19a42ce4297ae89ae0ae2fea674@zeshmbx08.spreadtrum.com>
 <f43b60591b5d49a4b815c5442233f105@zeshmbx08.spreadtrum.com>
 <20261202190429.GC338490@google.com>
 <35bcc428f6c0956f414a394d333e8e63@zeshmbx08.spreadtrum.com>
 <6e1ac631ecc44f41a38e8734cfffaca6@zeshmbx08.spreadtrum.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <6e1ac631ecc44f41a38e8734cfffaca6@zeshmbx08.spreadtrum.com>

On Thu, Dec 03, 2026 at 11:07:09AM +0000, 周伟江 (Weijiang Zhou) wrote:
> Hi Eric,
> 
> A quick note to let you know that we have resent the series as
> [RFC PATCH v2 0/4 - 4/4] (this thread), inline this time, following
> your feedback on the format.  Our mail team has also removed the
> corporate footer that asked recipients to delete the emails.
> 
> Could you confirm the five messages arrived intact - i.e. the patches
> apply cleanly and there are no leftover formatting problems?  If the
> whitespace or anything else still looks off on your side, we will fix
> it right away.
> 
> No rush on the review itself; as before, we are glad to rework the
> series in whichever direction you prefer, and we have devices that
> reproduce the problem for verification.
> 
> Thanks again,
> Weijiang Zhou

Yes, they were received, since they are in the mailing list archive:
https://lore.kernel.org/dm-devel/35bcc428f6c0956f414a394d333e8e63@zeshmbx08.spreadtrum.com/#r

They don't apply to linux-dm/for-next or list a base-commit though,
which makes them difficult to review.  Sashiko also failed to apply your
patches, so it could not review them either.

Could you rebase it against the for-next branch of
https://git.kernel.org/pub/scm/linux/kernel/git/device-mapper/linux-dm.git
, use that as the --base for 'git format-patch', and resend?  Thanks!

- Eric
